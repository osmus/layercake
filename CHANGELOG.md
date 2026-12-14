# Changelog

All notable changes to this project will be documented in this file.

Versioning of this project adheres to the [Semantic Versioning](https://semver.org/spec/v2.0.0.html) spec.

## v0.4.1

Released 2026-12-14

- spell neighbourhood correctly in settlements.sql (a typo was excluding all place=neighbourhood nodes from this layer)
- upgrade to DuckDB 2.0 and duckdb-osmium 0.6.1, the latter of which has significant performance improvements


## v0.4.0

Released 2026-09-13

- add a waterways layer
- add a wetlands layer
- add `timestamp` and `version` columns to all layers
- layers are now allowed to contain NULL geometries (if geometry construction fails for an element)

Sidenote: Layercake has a new website and download tool! https://layercake.openstreetmap.us/

## v0.3.0

Released 2026-08-04

- add a POIs layer
- add an addresses layer
- remove `addr:*` columns from buildings layer
- add `--osmium-index-type` and `--duckdb-memory-limit` CLI flags

## v0.2.0

Released 2026-04-13

- Flatten `tags` struct into top-level columns
- Use [duckdb-osmium](https://github.com/jake-low/duckdb-osmium/) to read OSM PBF instead of pyosmium
- Switch from Debian to Alpine container base image

## v0.1.0

First tagged version of Layercake, released 2026-03-30.

Changes since first public version:
- spatially sort output features and compress output GeoParquet files with zstd
- add boundaries, settlements, and parks layers

## 0eef31d

First public version of Layercake, published on 2025-04-21.

Included two layers: buildings and highways. Used Python scripts to extract features from OSM PBF (using pyosmium) and write them to GeoParquet (using pyarrow).
