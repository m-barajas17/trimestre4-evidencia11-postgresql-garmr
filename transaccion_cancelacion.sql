BEGIN;
SELECT cancelar_analisis(2,1,'Se reprogramará la revisión del sitio.');
COMMIT;
SELECT id,estado,motivo_cancelacion FROM analisis WHERE id=2;
SELECT evento FROM auditoria WHERE analisis_id=2;
