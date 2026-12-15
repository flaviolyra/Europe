CREATE PROCEDURE delete_reaches()
LANGUAGE 'plpgsql'
AS
$BODY$
BEGIN
DELETE FROM hydrography WHERE gid IN (SELECT gid FROM reaches_delete);
END;
$BODY$;

