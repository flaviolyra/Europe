Europe Hydrography Database
===========================

The Europe Hydrography Database is a PostHydro database (https://posthydro.readthedocs.io/en/latest/index.html), created on top of the European Catchments and Rivers Network System (Ecrins) database, developed by the European Environment Agency. As a PostHydro database, it can be queried, in terms of downstream and upstream, for basic (reaches and contributing areas) and other added features, by ordinary relational database queries.	.

Database Creation
-----------------

The Europe Hydrography Database was developed from the European Catchments and Rivers Network System (Ecrins) database. The original Ecrins hydrography tables (c_tr, zhyd, rivname), where extracted and treated at first by some Ecrins specific routines in the database, and then by routines within the PostHydro framework database, from which the Europe database stems, in order to become a PostHydro compliant database.

Ecrins Database Checking and Correction
---------------------------------------

With the assistence of routines provided on the PostHydro database, the Europe database was extensively checked for connection of the reaches, logical (to and from nodes connection) and geometrical (coincidence of to and from reaches endpoints), as well as absence of triple connections (more than two upstream reaches in a connecting node - they render the pfafstetter coding of the reaches impossible). The corrections were made by deleting some reaches and adding new corrected reaches, using information in OpenStreetMap and Google Earth, and by node renumbering, in some cases.

Development of the Europe Database
----------------------------------

The development of a PostHydro database of a region involves the Pfafstetter coding of their basin's reaches.

This process starts with the coding of the basins, as a seed code, from which their reaches are further coded. This seed coding is done according to Pfafstetter principles, by considering the coastline as a main river, flowing counterclockwise. The difference between Pfafstetter original proposal and the way PostHydro implements it, concerns basins flowing to islands shores (not dealt with by Pfafstetter) and to inner seas - Pfafstetter treats only one inner sea per continent, which is usually not enough. PostHydro's way is to build a composite coastline, made of segments on the continental, island and inner seas shores, from which the basins seed code is developed.

The Ecrins database does not provide coastlines, which were developed from the Ecrins contributing areas (zhyd table) borders, with some correction from Ecrins country table (ctry), OpenStreeMap and Google Earth. From these properly oriented (earth to the right) individual coastlines, a composite coastline was developed by PostHydro routines, according to a table, coastal_lines_connection, describing coastline connections. The connections are described in the table by level (level 1 being connections from the main continental lines to islands or inner seas nearby, 2 from these to lines to other islands or inner seas coastlines, and so on), "from line" and "to line" ids, with their names. The composite line consists of connected coastlines segments, by jumping from one coastline to the next at their connect points, taken from the coastal_connect_points table. This table is built by PostHydro from the connecting coastal lines nearest points, unless otherwise specified in the special_connect_points table, which was used to specify more harmonic inner seas connect points.

The main coastlines "downstream to upstream" sequence in the Europe database starts with the Caspian Sea shoreline, followed by a ficticious Persian Gulf shoreline (actually just the Tigris basin mouth node), to a Mediterranean part of the Europe coastline, involving also the Black Sea shore, until Portugal (Europe 1), to an Atlantic part of the shore, including North Sea and the Baltic until the southern tip of Finland (Europe 2), to the remainder of the Baltic shore and the North Atlantic until the White Sea (Europe 3).

The basins along the main and connecting shorelines are described by the ordered_mouth_nodes table, with their order on the composite line as primary key, node number, mouth reach number, coastal line id and point location on the line.

The reaches table (hydrography) takes from the Ecrins c_tr table reach id and geometry, to and from nodes and river code. River names were taken from the Ecrins rivname table. Contributing areas (contrib_area table) are single polygon geometries taken from Ecrins zhyd table.

PostHydro routines associate contributing areas	in the table to reaches, calculate reaches lengths and areas, calulate maximum length upstream, accumulate area upstream, calculate distances to basin and river mouth, set is_down_rch to downstream reaches in a contributing area and is_main_rch to main reaches across a contributing area.

Mouth nodes got a seed Pfafstetter code based on their position on the composite coastline and area upstream. Basins reaches got their Pfafstetter codes (reach code and stream code) by expanding their seed code, based on their connected reaches and areas upstream.

The complete procedure for developing the Europe database with its additional features is described in StepsForBuildingEuropeDatabase.txt.

Additional Features
-------------------

Two additional features from the Ecrins database were extracted, referenced to hydrography (hydroreferenced) and incorporated to Europe Hydrography Database, using PostHydro routines.

The first, dams, based on the Ecrins dams table, is a feature that was referenced to the hydrography by point info referencing routines in PostHydro template database.

Point info referencing is done by adding to the original table columns that locate the feature on a hydrography reach (reach id, river code and name, distance of the point on the reach to the basin and river mouths, among others). Some points represent features directly on hydrography reaches, some others are located on non represented reaches, that flow to an influence point on the represented hydrography.
An extensive work was done, using Google, Google Earth and OpenStreetMap, to locate precisely the still existing dams and influence points (in case of dams not on the represented hydrography).

The other is a spatial feature, countries, extracted from the ctry Ecrins table.

Hydroreferenced spatial features are represented by three tables: a multilingual key table that explains the feature ids; a non accumulated table with a value for every feature id on an elementary contributing area; an accumulated table with a value for every feature id corresponding to the area upstream of an elementary contributing area, including it. The accumulating process, to generate this last table, is handled by a PostHydro routine.

Creating Europe Database
------------------------

The Europe database can be created on top of a PostGIS enabled database, using the europe.gz file with:

gunzip -c europe.gz | psql -U your_username -d europe


Using Europe Database
---------------------

Like any other PostHydro database, Europe database can be queried in plain, non spatial, SQL, for any of its features, whether basic like reaches and contributing areas or additional features (https://posthydro.readthedocs.io/en/latest/index.html).

A client application has been developed to explore these capabilities on a QGIS desktop. This application is guided by a table called information_application on the database, actually a directory of information on the database. These same principles used in this desktop client can be used to develop any other database client, such as a web client, for example.

An example QGIS project is available as europe.qgz, with layers oriented_coastal_lines, ordered_mouth_nodes, dams.geom, contrib_area, hydrography, and ctry - accessed from europe database on a localhost (port 5432) installed PostGIS, plus an OpenStreetMap layer. Once the database is created at this location and the upstream_downstream plugin is installed on QGIS, the database can be queried as shown in https://posthydro.readthedocs.io/en/latest/desktopclient.html. The europe database, of course, can be installed elsewhere, even at a remote location, and the layers modified to point to it.

The zipped QGIS plugin is available in https://github.com/flaviolyra/PostHydro/upstream_downstream/zip_build/upstream_downstream.zip.




