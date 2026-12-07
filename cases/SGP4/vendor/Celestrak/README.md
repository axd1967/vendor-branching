# Celestrak as vendor

Celestrak provides following:

- an API-like access that is needed by developers wishing to get TLE data
- the SGP4 routines (TODO)
 
## The Celestrak URI template

Celestrak explains how to query its database at https://celestrak.org/NORAD/documentation/gp-data-formats.php under the heading "The Implementation".
This is a valuable file that should be vendored as it documents the interface and can change.

## See also

Note: in general, anything that might be developer documentation could be provided in an easy to ingest format (single files) so that vendor drops run smoothly.
