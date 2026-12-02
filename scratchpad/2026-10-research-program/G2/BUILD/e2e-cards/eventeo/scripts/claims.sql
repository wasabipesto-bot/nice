SELECT count(*) fields_with_2plus_subs, min(field_id), max(field_id) FROM (SELECT field_id FROM midout_submissions GROUP BY 1 HAVING count(*)>1) x;
SELECT f.id field, count(c.id) claims, array_agg(c.id ORDER BY c.id) FROM midout_fields f JOIN midout_claims c ON c.field_id=f.id WHERE f.id>21 GROUP BY 1 HAVING count(c.id)>1 ORDER BY 1;
SELECT count(*) claims, count(s.id) with_sub FROM midout_claims c LEFT JOIN midout_submissions s ON s.claim_id=c.id;
SELECT c.id, c.field_id, c.claim_time, f.check_level FROM midout_claims c JOIN midout_fields f ON f.id=c.field_id LEFT JOIN midout_submissions s ON s.claim_id=c.id WHERE s.id IS NULL ORDER BY c.id;
