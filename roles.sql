CREATE ROLE garmr_lectura NOLOGIN;
CREATE ROLE garmr_operacion NOLOGIN;
CREATE ROLE garmr_migracion NOLOGIN;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO garmr_lectura,garmr_operacion;
GRANT SELECT ON sitio,analisis,hallazgo,informe,resumen_riesgo TO garmr_lectura;
GRANT SELECT,INSERT,UPDATE ON sitio,analisis,hallazgo,informe,auditoria TO garmr_operacion;
GRANT SELECT ON usuario,pyme TO garmr_operacion;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA public TO garmr_operacion;
GRANT EXECUTE ON FUNCTION cancelar_analisis(bigint,bigint,text) TO garmr_operacion;
GRANT USAGE,CREATE ON SCHEMA public TO garmr_migracion;
-- El rol de operación es de servicio confiable. El aislamiento de lectura por pyme requiere API autenticada o RLS; no está implementado aquí. Para alterar objetos existentes, la migración requiere su propiedad mediante una sesión administrada.
