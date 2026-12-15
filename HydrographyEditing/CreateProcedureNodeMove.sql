CREATE PROCEDURE node_move()
LANGUAGE 'plpgsql'
AS
$BODY$
DECLARE
node_point geometry(Point);
up_reach integer;
down_reach integer;
BEGIN
FOR up_reach, down_reach IN SELECT uprch, downrch FROM node_to_move
  LOOP
  -- get up reach end point into node_point
  SELECT ST_PointN(geom, -1) FROM (SELECT geom FROM hydrography WHERE gid = up_reach) AS a INTO node_point;
  -- update down reach start point to node_point
  UPDATE hydrography SET geom = ST_SetPoint(geom, 0, node_point) WHERE gid = down_reach;
  END LOOP;
END;
$BODY$;

