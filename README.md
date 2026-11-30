# GARMR - Evidencia 11: PostgreSQL

Autor: Miguel Barajas.

Modelo académico del proyecto de ciberseguridad web GARMR: pymes, usuarios, sitios, análisis, hallazgos, informes y auditoría. Datos ficticios; no contiene análisis de sitios reales.

## Reconstruir en una base vacía

Con PostgreSQL y psql, crear una base vacía llamada garmr_a y ejecutar en este orden:

```sh
psql -X -v ON_ERROR_STOP=1 -d garmr_a -f migrations/001_nucleo.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_a -f migrations/002_consultas_e_indices.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_a -f migrations/003_semillas.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_a -f consultas.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_a -f transaccion_cancelacion.sql
```

Configurar roles.sql una sola vez por clúster con una sesión administrada. Los roles son de servicio; el aislamiento de lectura por pyme requiere una API autenticada o RLS y permanece pendiente. Consultar modelo.txt para el diseño.

## Resultados reales conservados

PostgreSQL nativo 19.0: dos reconstrucciones iguales, 7 tablas, 68 restricciones, 14 índices; cuatro rechazos de integridad, cancelación con auditoría, cuatro pruebas de permisos y restauración con igualdad de datos, estructura, índices, vistas y secuencias. Los JSON de pruebas/ incluyen SQL y salidas reales de la ejecución local; no se presentan como una nueva ejecución de GitHub ni como revisión de otra persona.

## Restaurar el respaldo

En una base nueva y vacía:

```sh
psql -X -v ON_ERROR_STOP=1 -d garmr_restaurada -f pruebas/respaldo_actual.sql
```

El respaldo es una exportación SQL propia desde la base viva, no un archivo de pg_dump. Los roles del clúster se configuran aparte. API, autenticación, consentimiento verificable y motor real de análisis permanecen pendientes de integración.
