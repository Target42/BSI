#include "OscalImporter.h"

#include "domain/RequirementLevel.h"
#include "domain/Standard.h"

#include <QHash>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRegularExpression>
#include <QStringList>

namespace {

const QRegularExpression paramInsertPattern(
    QStringLiteral("\\{\\{\\s*insert:\\s*param,\\s*([^}]+?)\\s*\\}\\}"));
const QRegularExpression catalogDatePattern(QStringLiteral("^\\d{4}-\\d{2}-\\d{2}"));

QString catalogVersionFromMetadata(const QJsonObject &metadata)
{
    const QStringList candidates = {
        metadata.value(QStringLiteral("last-modified")).toString(),
        metadata.value(QStringLiteral("version")).toString(),
    };
    for (const QString &raw : candidates) {
        const QString trimmed = raw.trimmed();
        if (catalogDatePattern.match(trimmed).hasMatch())
            return trimmed.left(10);
    }
    return QStringLiteral("Grundschutz++");
}

QString levelFromProps(const QJsonArray &props)
{
    for (const QJsonValue &value : props) {
        const QJsonObject prop = value.toObject();
        if (prop.value(QStringLiteral("name")).toString() != QStringLiteral("sec_level"))
            continue;
        const QString level = prop.value(QStringLiteral("value")).toString().trimmed();
        if (level == QStringLiteral("erhöht") || level == QStringLiteral("Erhöht"))
            return QStringLiteral("Erhöht");
        if (level.isEmpty())
            return QStringLiteral("Unbekannt");
        return level;
    }
    return QStringLiteral("Unbekannt");
}

QHash<QString, QString> mergeParams(const QHash<QString, QString> &inherited, const QJsonArray &params)
{
    QHash<QString, QString> out = inherited;
    for (const QJsonValue &value : params) {
        const QJsonObject param = value.toObject();
        const QString id = param.value(QStringLiteral("id")).toString().trimmed();
        if (id.isEmpty())
            continue;
        QStringList parts;
        for (const QJsonValue &item : param.value(QStringLiteral("values")).toArray()) {
            const QString text = item.toString().trimmed();
            if (!text.isEmpty())
                parts.append(text);
        }
        if (!parts.isEmpty())
            out.insert(id, parts.join(QStringLiteral(", ")));
        else {
            const QString label = param.value(QStringLiteral("label")).toString().trimmed();
            if (!label.isEmpty())
                out.insert(id, label);
        }
    }
    return out;
}

QString substituteParams(const QString &prose, const QHash<QString, QString> &params)
{
    if (prose.isEmpty() || params.isEmpty())
        return prose;
    QString result;
    int offset = 0;
    auto it = paramInsertPattern.globalMatch(prose);
    while (it.hasNext()) {
        const QRegularExpressionMatch match = it.next();
        result += prose.mid(offset, match.capturedStart() - offset);
        const QString value = params.value(match.captured(1).trimmed());
        result += value.isEmpty() ? match.captured(0) : value;
        offset = match.capturedEnd();
    }
    result += prose.mid(offset);
    return result;
}

QString controlText(const QJsonObject &control, const QHash<QString, QString> &params)
{
    QStringList statements;
    QStringList guidance;
    for (const QJsonValue &value : control.value(QStringLiteral("parts")).toArray()) {
        const QJsonObject part = value.toObject();
        const QString prose = substituteParams(part.value(QStringLiteral("prose")).toString(), params).trimmed();
        if (prose.isEmpty())
            continue;
        if (part.value(QStringLiteral("name")).toString() == QStringLiteral("guidance"))
            guidance.append(prose);
        else
            statements.append(prose);
    }
    QString text = statements.join(QStringLiteral("\n\n"));
    if (!guidance.isEmpty()) {
        const QString hint = QStringLiteral("Umsetzungshinweis:\n") + guidance.join(QStringLiteral("\n\n"));
        if (text.isEmpty())
            return hint;
        text += QStringLiteral("\n\n") + hint;
    }
    return text;
}

void walkControls(const QJsonArray &controls,
                  const Baustein &baustein,
                  const QHash<QString, QString> &inherited,
                  GrundschutzImportResult &result)
{
    for (const QJsonValue &value : controls) {
        if (!result.errorMessage.isEmpty())
            return;
        const QJsonObject control = value.toObject();
        const QString externalId = control.value(QStringLiteral("id")).toString().trimmed();
        if (externalId.isEmpty()) {
            result.errorMessage = QStringLiteral("Eine Anforderung in %1 hat keine Kennung.").arg(baustein.externalId);
            return;
        }
        const QHash<QString, QString> params =
            mergeParams(inherited, control.value(QStringLiteral("params")).toArray());
        const QString title = control.value(QStringLiteral("title")).toString().trimmed();
        Requirement requirement;
        requirement.standard = StandardType::GrundschutzPP;
        requirement.externalId = externalId;
        requirement.bausteinExternalId = baustein.externalId;
        requirement.title = title;
        requirement.text = controlText(control, params);
        requirement.level = requirementLevelFromString(levelFromProps(control.value(QStringLiteral("props")).toArray()));
        requirement.withdrawn = title.toUpper().startsWith(QStringLiteral("ENTFALLEN"));
        result.requirements.append(requirement);
        walkControls(control.value(QStringLiteral("controls")).toArray(), baustein, params, result);
    }
}

void walkGroups(const QJsonArray &groups, const QString &practiceTitle, GrundschutzImportResult &result)
{
    for (const QJsonValue &value : groups) {
        if (!result.errorMessage.isEmpty())
            return;
        const QJsonObject group = value.toObject();
        QString groupName = practiceTitle;
        if (groupName.isEmpty())
            groupName = group.value(QStringLiteral("title")).toString().trimmed();
        const QJsonArray controls = group.value(QStringLiteral("controls")).toArray();
        if (!controls.isEmpty()) {
            const QString externalId = group.value(QStringLiteral("id")).toString().trimmed();
            if (externalId.isEmpty()) {
                result.errorMessage = QStringLiteral("Eine OSCAL-Gruppe mit Anforderungen hat keine Kennung.");
                return;
            }
            Baustein baustein;
            baustein.standard = StandardType::GrundschutzPP;
            baustein.externalId = externalId;
            baustein.title = group.value(QStringLiteral("title")).toString().trimmed();
            baustein.groupName = groupName;
            baustein.catalogVersion = result.catalogVersion;
            result.bausteine.append(baustein);
            walkControls(controls, baustein, {}, result);
        }
        QString nextPractice = practiceTitle;
        if (nextPractice.isEmpty())
            nextPractice = group.value(QStringLiteral("title")).toString().trimmed();
        walkGroups(group.value(QStringLiteral("groups")).toArray(), nextPractice, result);
    }
}

} // namespace

GrundschutzImportResult importOscalCatalog(const QByteArray &bytes)
{
    GrundschutzImportResult result;
    const QJsonDocument doc = QJsonDocument::fromJson(bytes);
    if (!doc.isObject()) {
        result.errorMessage = QStringLiteral("OSCAL-JSON konnte nicht gelesen werden.");
        return result;
    }
    const QJsonObject root = doc.object();
    if (!root.contains(QStringLiteral("catalog"))) {
        if (root.contains(QStringLiteral("profile"))) {
            result.errorMessage = QStringLiteral(
                "Das ist ein OSCAL-Profil. Bitte den aufgelösten Katalog importieren "
                "(Grundschutz++-resolved_catalog.json).");
            return result;
        }
        result.errorMessage = QStringLiteral("Kein OSCAL-Katalog in der Datei.");
        return result;
    }
    const QJsonObject catalog = root.value(QStringLiteral("catalog")).toObject();
    result.catalogVersion = catalogVersionFromMetadata(catalog.value(QStringLiteral("metadata")).toObject());
    walkGroups(catalog.value(QStringLiteral("groups")).toArray(), {}, result);
    if (!result.errorMessage.isEmpty())
        return result;
    if (result.requirements.isEmpty()) {
        result.errorMessage = QStringLiteral("Der OSCAL-Katalog enthält keine Anforderungen.");
        return result;
    }
    result.success = true;
    return result;
}
