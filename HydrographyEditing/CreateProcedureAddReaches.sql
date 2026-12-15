CREATE PROCEDURE add_reaches()
LANGUAGE 'plpgsql'
AS
$BODY$
BEGIN
INSERT INTO hydrography (gid, fnode, tnode, rivcode, rivname, geom)
SELECT gid, fnode, tnode, rivcode, rivname, geom FROM reaches_add;
END;
$BODY$;

