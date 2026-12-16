QT       += core gui widgets sql xml printsupport network

CONFIG += c++17

TARGET = ISMS
TEMPLATE = app

INCLUDEPATH += src

SOURCES += \
    src/main.cpp \
    src/app/AppContext.cpp \
    src/app/AppPaths.cpp \
    src/app/AppSettings.cpp \
    src/catalog/GrundschutzImporter.cpp \
    src/catalog/OscalImporter.cpp \
    src/catalog/RequirementTextFormatter.cpp \
    src/catalog/XmlTextExtractor.cpp \
    src/net/ApiClient.cpp \
    src/net/HttpCatalogRepository.cpp \
    src/net/HttpMeasureRepository.cpp \
    src/net/HttpProjectRepository.cpp \
    src/net/HttpTargetObjectRepository.cpp \
    src/net/HttpTeamService.cpp \
    src/net/HttpNotificationService.cpp \
    src/persistence/CatalogRepository.cpp \
    src/persistence/Database.cpp \
    src/persistence/MeasureRepository.cpp \
    src/persistence/ProjectRepository.cpp \
    src/persistence/TargetObjectRepository.cpp \
    src/services/BausteinRecommendationService.cpp \
    src/services/CockpitService.cpp \
    src/services/ReportExporter.cpp \
    src/services/ReportService.cpp \
    src/ui/MainWindow.cpp \
    src/ui/dialogs/BausteinRecommendationDialog.cpp \
    src/ui/dialogs/BausteinViewDialog.cpp \
    src/ui/dialogs/CatalogSearchDialog.cpp \
    src/ui/dialogs/CockpitDialog.cpp \
    src/ui/dialogs/CreateUserDialog.cpp \
    src/ui/dialogs/LoginDialog.cpp \
    src/ui/dialogs/MeasureDialog.cpp \
    src/ui/dialogs/MoveTargetObjectDialog.cpp \
    src/ui/dialogs/ProjectOpenDialog.cpp \
    src/ui/dialogs/ProjectDialog.cpp \
    src/ui/dialogs/ProjectMembersDialog.cpp \
    src/ui/dialogs/ReportDialog.cpp \
    src/ui/dialogs/TargetObjectDialog.cpp \
    src/ui/dialogs/TextEditorDialog.cpp \
    src/ui/models/BausteinTreeModel.cpp \
    src/ui/models/CockpitTableModel.cpp \
    src/ui/models/MeasureTableModel.cpp \
    src/ui/spell/HunspellSpellSupport.cpp \
    src/ui/models/ReportTableModel.cpp \
    src/ui/models/RequirementTableModel.cpp \
    src/ui/models/TargetObjectTreeModel.cpp

HEADERS += \
    src/app/AppContext.h \
    src/app/AppPaths.h \
    src/app/AppSettings.h \
    src/catalog/GrundschutzImporter.h \
    src/catalog/OscalImporter.h \
    src/catalog/RequirementTextFormatter.h \
    src/catalog/XmlTextExtractor.h \
    src/net/ApiClient.h \
    src/net/HttpCatalogRepository.h \
    src/net/HttpJson.h \
    src/net/HttpMeasureRepository.h \
    src/net/HttpProjectRepository.h \
    src/net/HttpTargetObjectRepository.h \
    src/net/HttpTeamService.h \
    src/net/HttpNotificationService.h \
    src/domain/ApplicabilityStatus.h \
    src/domain/AssessmentStatus.h \
    src/domain/BausteinApplicability.h \
    src/domain/BausteinRecommendation.h \
    src/domain/Baustein.h \
    src/domain/BausteinReview.h \
    src/domain/CockpitItem.h \
    src/domain/Measure.h \
    src/domain/Notification.h \
    src/domain/MeasureStatus.h \
    src/domain/Project.h \
    src/domain/ProtectionNeed.h \
    src/domain/ReportRow.h \
    src/domain/Requirement.h \
    src/domain/RequirementAssessment.h \
    src/domain/RequirementLevel.h \
    src/domain/SaveResult.h \
    src/domain/ServerUser.h \
    src/domain/Standard.h \
    src/domain/TargetObject.h \
    src/domain/TargetObjectType.h \
    src/persistence/CatalogRepository.h \
    src/persistence/Database.h \
    src/persistence/ICatalogRepository.h \
    src/persistence/IMeasureRepository.h \
    src/persistence/IProjectRepository.h \
    src/persistence/ITargetObjectRepository.h \
    src/persistence/MeasureRepository.h \
    src/persistence/ProjectRepository.h \
    src/persistence/TargetObjectRepository.h \
    src/services/BausteinRecommendationService.h \
    src/services/CockpitService.h \
    src/services/Inheritance.h \
    src/services/ReportExporter.h \
    src/services/ReportService.h \
    src/ui/MainWindow.h \
    src/ui/TableViewHelper.h \
    src/ui/dialogs/BausteinRecommendationDialog.h \
    src/ui/dialogs/BausteinViewDialog.h \
    src/ui/dialogs/CatalogSearchDialog.h \
    src/ui/dialogs/CockpitDialog.h \
    src/ui/dialogs/CreateUserDialog.h \
    src/ui/dialogs/LoginDialog.h \
    src/ui/dialogs/MeasureDialog.h \
    src/ui/dialogs/MoveTargetObjectDialog.h \
    src/ui/dialogs/ProjectOpenDialog.h \
    src/ui/dialogs/ProjectDialog.h \
    src/ui/dialogs/ProjectMembersDialog.h \
    src/ui/dialogs/ReportDialog.h \
    src/ui/dialogs/TargetObjectDialog.h \
    src/ui/dialogs/TextEditorDialog.h \
    src/ui/models/BausteinTreeModel.h \
    src/ui/models/CockpitTableModel.h \
    src/ui/models/MeasureTableModel.h \
    src/ui/models/ReportTableModel.h \
    src/ui/models/RequirementTableModel.h \
    src/ui/models/TargetObjectTreeModel.h \
    src/ui/spell/HunspellSpellSupport.h

# Hunspell nur unter Linux, wenn die Dev-Header installiert sind.
# Unter Windows bleibt der Spell-Support ein No-Op (kein Link auf hunspell).
unix:!macx {
    exists(/usr/include/hunspell/hunspell.h) {
        DEFINES += HAVE_HUNSPELL
        LIBS += -lhunspell
    }
}

qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
