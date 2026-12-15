CREATE TABLE reaches_add
(
    gid integer PRIMARY KEY,
    fnode integer,
    tnode integer,
    rivcode text,
    rivname text,
    geom geometry(LineString)
);

