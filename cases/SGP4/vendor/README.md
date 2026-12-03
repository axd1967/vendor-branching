This is an example that imports various SGP4 related vendors: Celestrak anc CCSDS.

In a first iteration, we focus on the artefacts that should be imported.

Both cases are nontrivial vendor drops even if they are exposed as Git repositories:

- from Celestrak, the query format is vendor dropped from an HTML page.
- from CCSDS, a partial alien vendor drop followed by some stripping is performed because the entire repo is too large.

Each vendor has its own VENDOR.md file.

## Celestrak

Celestrak artefacts to vendor:
	- query definition
	- the SGP4 routines

Details at [Celestrak](Celestrak/README.md).

## CCSDS OMM

(TODO)

Note: https://spacedatastandards.org is the GitHub pages site of https://github.com/DigitalArsenal/spacedatastandards.org.

This case is focused on SGP4, which needs OMM data.

Details at [CCSDS](CCSDS/README.md).

