BEGIN;
CREATE INDEX idx_analisis_sitio_fecha ON analisis(sitio_id,creado_en DESC);
CREATE INDEX idx_hallazgo_analisis_severidad ON hallazgo(analisis_id,severidad);
CREATE VIEW resumen_riesgo AS SELECT a.id analisis_id,a.pyme_id,a.estado,count(h.id) hallazgos,count(h.id) FILTER(WHERE h.severidad='alta') altos FROM analisis a LEFT JOIN hallazgo h ON h.analisis_id=a.id GROUP BY a.id;
CREATE FUNCTION cancelar_analisis(p_id bigint,p_pyme bigint,p_motivo text) RETURNS void LANGUAGE plpgsql AS $$
DECLARE v_estado text;
BEGIN
 SELECT estado INTO v_estado FROM analisis WHERE id=p_id AND pyme_id=p_pyme FOR UPDATE;
 IF NOT FOUND THEN RAISE EXCEPTION 'Análisis no encontrado para la pyme' USING ERRCODE='P0002'; END IF;
 IF v_estado<>'pendiente' THEN RAISE EXCEPTION 'Solo se cancela desde pendiente' USING ERRCODE='23514'; END IF;
 IF p_motivo IS NULL OR length(btrim(p_motivo)) NOT BETWEEN 1 AND 250 THEN RAISE EXCEPTION 'Motivo requerido: 1 a 250 caracteres' USING ERRCODE='23514'; END IF;
 UPDATE analisis SET estado='cancelado',motivo_cancelacion=btrim(p_motivo) WHERE id=p_id;
 INSERT INTO auditoria(analisis_id,evento) VALUES(p_id,'cancelacion');
END; $$;
REVOKE ALL ON FUNCTION cancelar_analisis(bigint,bigint,text) FROM PUBLIC;
COMMIT;
