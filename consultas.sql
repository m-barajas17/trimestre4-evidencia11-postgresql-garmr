-- G1: sitios por pyme
SELECT pyme_id,count(*) sitios FROM sitio GROUP BY pyme_id ORDER BY 1;
-- G2: riesgo agregado
SELECT * FROM resumen_riesgo ORDER BY analisis_id;
-- G3: informes de ambas audiencias
SELECT analisis_id,tipo,version FROM informe WHERE analisis_id=1 ORDER BY tipo;
-- G4: último análisis del sitio
SELECT id,estado FROM analisis WHERE sitio_id=1 ORDER BY creado_en DESC LIMIT 1;
