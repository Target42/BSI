#ifndef CATALOG_OSCALIMPORTER_H
#define CATALOG_OSCALIMPORTER_H

#include "catalog/GrundschutzImporter.h"

#include <QByteArray>

GrundschutzImportResult importOscalCatalog(const QByteArray &bytes);

#endif
