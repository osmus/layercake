COPY (
  WITH raw AS (
    SELECT type, id, tags, version, timestamp, geometry
    FROM '{{INPUT}}'
    WHERE tags['highway'] IS NOT NULL
      AND (
        kind = 'node'
        OR (kind = 'line' AND (tags['area'] IS NULL OR tags['area'] != 'yes'))
        OR (kind = 'area' AND (type = 'relation' OR tags['area'] = 'yes'))
      )
  )
  SELECT
    type,
    id,
    tags['highway']             AS highway,
    tags['service']             AS service,
    tags['crossing']            AS crossing,
    tags['crossing:markings']   AS "crossing:markings",
    tags['cycleway']            AS cycleway,
    tags['cycleway:left']       AS "cycleway:left",
    tags['cycleway:right']      AS "cycleway:right",
    tags['cycleway:both']       AS "cycleway:both",
    tags['footway']             AS footway,
    tags['construction']        AS construction,
    tags['name']                AS name,
    tags['ref']                 AS ref,
    tags['bridge']              AS bridge,
    tags['covered']             AS covered,
    tags['junction']            AS junction,
    tags['lanes']               AS lanes,
    tags['lanes:forward']       AS "lanes:forward",
    tags['lanes:backward']      AS "lanes:backward",
    tags['turn:lanes']          AS "turn:lanes",
    tags['turn:lanes:forward']  AS "turn:lanes:forward",
    tags['turn:lanes:backward'] AS "turn:lanes:backward",
    tags['layer']               AS layer,
    tags['lit']                 AS lit,
    tags['sidewalk']            AS sidewalk,
    tags['sidewalk:left']       AS "sidewalk:left",
    tags['sidewalk:right']      AS "sidewalk:right",
    tags['sidewalk:both']       AS "sidewalk:both",
    tags['smoothness']          AS smoothness,
    tags['surface']             AS surface,
    tags['tracktype']           AS tracktype,
    tags['tunnel']              AS tunnel,
    tags['wheelchair']          AS wheelchair,
    tags['width']               AS width,
    tags['access']              AS access,
    tags['bicycle']             AS bicycle,
    tags['bus']                 AS bus,
    tags['foot']                AS foot,
    tags['hgv']                 AS hgv,
    tags['maxspeed']            AS maxspeed,
    tags['motor_vehicle']       AS motor_vehicle,
    tags['motorcycle']          AS motorcycle,
    tags['oneway']              AS oneway,
    tags['oneway:bicycle']      AS "oneway:bicycle",
    tags['toll']                AS toll,
    version,
    timestamp,
    {
      xmin: ST_XMin(geometry)::FLOAT,
      ymin: ST_YMin(geometry)::FLOAT,
      xmax: ST_XMax(geometry)::FLOAT,
      ymax: ST_YMax(geometry)::FLOAT
    } AS bbox,
    geometry
  FROM raw
) TO '{{OUTPUT}}' WITH (FORMAT PARQUET, COMPRESSION ZSTD);
