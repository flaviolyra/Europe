CREATE PROCEDURE correct_node_number()
LANGUAGE 'plpgsql'
AS
$BODY$
BEGIN
UPDATE hydrography SET tnode = nr.tnode
FROM node_renumber AS nr WHERE hydrography.gid = nr.reachid AND nr.tnode IS NOT NULL;
UPDATE hydrography SET fnode = nr.fnode
FROM node_renumber AS nr WHERE hydrography.gid = nr.reachid AND nr.fnode IS NOT NULL;
END;
$BODY$;

