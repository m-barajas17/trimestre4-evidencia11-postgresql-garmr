BEGIN;
INSERT INTO pyme(nombre) VALUES('Café Nube Demo'),('Tienda Brisa Demo');
INSERT INTO usuario(pyme_id,nombre,correo,rol) VALUES(1,'Miguel Demo','miguel@example.test','propietario'),(1,'Analista Demo','analista@example.test','analista'),(2,'Sofía Demo','sofia@example.test','propietario');
INSERT INTO sitio(pyme_id,nombre,url,autorizado) VALUES(1,'Café Nube Demo','https://cafe.example',true),(2,'Tienda Brisa Demo','https://tienda.example',true);
INSERT INTO analisis(pyme_id,sitio_id,solicitante_id,estado,creado_en) VALUES(1,1,1,'finalizado','2026-11-23T10:00:00-05:00'),(1,1,1,'pendiente','2026-11-23T11:00:00-05:00'),(2,2,3,'pendiente','2026-11-23T12:00:00-05:00');
INSERT INTO hallazgo(analisis_id,titulo,severidad,evidencia,recomendacion,explicacion) VALUES(1,'Cabecera Content-Security-Policy ausente','media','Respuesta simulada sin CSP','Definir y probar una política de contenido','Solicite al proveedor configurar una protección adicional del navegador.'),(1,'Cookie de sesión sin atributo Secure','alta','Set-Cookie simulado sin Secure','Aplicar Secure y usar HTTPS','Revise que la sesión se transmita solo por conexión cifrada.');
INSERT INTO informe(analisis_id,tipo,version,contenido) VALUES(1,'tecnico',1,'Informe simulado: dos hallazgos de configuración; no demuestra explotación.'),(1,'ejecutivo',1,'Priorice proteger la sesión y coordine los ajustes con su proveedor.');
INSERT INTO auditoria(analisis_id,evento,creado_en) VALUES(1,'finalizacion_demo','2026-11-23T10:01:00-05:00');
COMMIT;
