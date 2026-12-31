# Vendor artefacts in Stellarium

Stellarium was the project that drew my attention to this issue. It is constantly benefiting from open source artefacts and being enriched with text/data/source files that are **copy-pasted** from places outside Stellarium.

This document discusses vendor branching issues in Stellarium.

1. the recipe for a generic vendor branch strategy is explained [here](../../README.md).
1. SGP4 related vendor branching aspects (used in the Satellite plugin) are dealt with [here](../SGP4/README.md).

### The problem

The Stellarium project regularly "copy-pastes" files from the outside. 

An attempt was made to bring the attention to the issue in this [discussion](https://github.com/Stellarium/stellarium/discussions/1856).

A solution to this problem is called [Vendor Branching](../../README.md).

Often this will be easier than CPM. For example, read the root [MAINTAINER_BUSINESS.md](https://github.com/Stellarium/stellarium/tree/master/MAINTAINER_BUSINESS.md); notice that the proposed approach becomes complicated when changes need to be made.

## Artefacts that have been copy-pasted into Stellarium
Please note: this was (and tends to still be) a common, if not standard approach by most contributors. 

Notice how it is not always obvious to trace back original files. For example, in the case of ephemeride routines, these reside in "ancient", core Stellarium files. These routines likely were copied (and *maybe* recent changes have been manually  and painfully incorporated in Stellarium). One aspect of the recommended vendor branch procedure details how to include such *meta information* so as to help find back the (original, root) source at all times.

All URLs below link to the `master` version, which - ideally - may have dealt with the vendor branching issue...

### Examples:

There are lots of artefacts that (still, and more and more) get copy-pasted in Stellarium without the maintainers understanding the concept and its consequences.

**Prior note: the [CREDITS](https://github.com/Stellarium/stellarium/blob/master/CREDITS.md) do list copied artefacts.** This can be considered a primitive kind of vendor file.

Many source code comments also refer to countless pages that have disappeared. Just one example: [this comment](https://github.com/Stellarium/stellarium/blob/f5d37231dc87ca5e88d3bdb7e51fe5ab9797e544/src/core/StelUtils.cpp#L2767-L2771). http://astro.ukho.gov.uk/nao/lvm/Table-S15.2020.txt is dead or moved, so if these values ever change (the code refers to 2016 and 202), we will not know.

- the Stellarium data repository](https://github.com/Stellarium/stellarium-data) contains lots of copied data
	- the [Washington Double Star Catalog](https://www.astro.gsu.edu/wds/)
		- transformation scripts are hopefully found in the [separate data repository](https://github.com/Stellarium/stellarium-data/tree/master/WDS) but the link is not mentioned
	- [geonames data](https://github.com/Stellarium/stellarium-data/tree/master/geonames)
		- copy pasta from https://www.geonames.org/recent-changes.html ("recent changes"?)
	- https://github.com/Stellarium/stellarium-data/tree/master/hipster/ext_src
		- [std_image.h has version 2.15 dating 2017](https://github.com/Stellarium/stellarium-data/blob/master/hipster/ext_src/stb/stb_image.h), vendor meanwhile is at [version 2.34 dating 2026-11](https://github.com/nothings/stb/blob/master/stb_image.h)
- more to be confirmed: data from https://stellarium.org:
	- https://stellarium.org/json/MeteorShowers.json (copy from imo.net)
	- https://www.stellarium.org/json/exoplanets.json
	- https://stellarium.org/json/novae.json
	- https://stellarium.org/json/pulsars.json
	- https://stellarium.org/json/quasars.json
	- https://stellarium.org/json/supernovae.json
	- HIPS 
	- data.stellarium.org/surveys/dss
	- https://data.stellarium.org/surveys/hipslist
	- TOAST data
- referring to external libraries is wrong
	- in src/core/modules/AtmosphereShowMySky.cpp: *"// ShowMySky library API is documented online at https://10110111.github.io/CalcMySky/showmysky-api.html"* -> this should be moved to a vendor branch instead.
- code in other plugins
	- plate solver: http://nova.astrometry.net/
	- nebula textures: https://nova.astrometry.net
	- solar system editor
	- GRS data?
- various libraries under [src/external](https://github.com/Stellarium/stellarium/tree/master/src/external)
	- note: [src/external/qtcompress/qzip.cpp](https://github.com/Stellarium/stellarium/tree/master/src/external/qtcompress/qzip.cpp) is a copy from QtGui 2013 and which has itself (sic) been modified
<!-- FIXME 
- references to CdC (eg https://github.com/pchev/skychart/blob/b2e4038f70bdff0cf994846aea39dff2c05a03bc/skychart/cu_catalog.pas#L6572-L6586) 
	- see also https://astronomy.stackexchange.com/questions/48492/how-can-i-convert-a-gaia-magnitude-g-to-johnson-v
-->
- [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake). This is a simple example where vendoring can further simplify things. For example, the local history of [CPM.cmake](https://github.com/Stellarium/stellarium/commits/master/cmake/modules/CPM.cmake) is no more than a series of *manual* updates that can perfectly be done with successive vendor drops.
- copying code
	- plugins/RemoteControl/src/qtwebapp ?
	- plugins/RemoteControl/webroot ?
	- solar system editor
		- references to 
			- https://minorplanetcenter.net/iau/info/CometOrbitFormat.html
			- http://www.minorplanetcenter.org/iau/Ephemerides/Comets/Soft00Cmt.txt
			- http://www.minorplanetcenter.org/iau/Ephemerides/Bright/2010/Soft00Bright.txt
			- https://pds-smallbodies.astro.umd.edu/data_sb/resources/designation_formats.shtml ?
			- https://minorplanetcenter.net/iau/info/PackedDes.html ?
			- https://www.minorplanetcenter.net/iau/MPCORB/AllCometEls.txt ?
	- from [Celestia](https://github.com/Stellarium/stellarium/blob/e0750c36b5becfe8704424edb6fd40e5c51531af/ChangeLog#L1444) *(TODO: find out which code that is)*
- the [JSON parser](https://github.com/Stellarium/stellarium/blob/74b6264d6541f261840a771820262b884a905249/src/core/StelJsonParser.hpp#L28)
- [quasar data](https://github.com/Stellarium/stellarium/tree/master/plugins/Quasars/util/quasars.tsv)
- Almagest data (minor fixes, of course - this is essentially frozen data). But is Stellarium the holder/manager for this data?
- [HTC algorithms](https://github.com/Stellarium/stellarium/blob/master/src/core/planetsephems/htc20b.c) (Helene, Telesto, and Calypso (Lagrangian satellites of Dione) 
	- based on [IMCCE](ftp://ftp.imcce.fr/pub/ephem/satel/htc20/htc20.f) ? )
- The SPG4 routines
	- please see also the [SGP4 case](cases/SGP4/README.md)
	- the [gsatellite directory](https://github.com/Stellarium/stellarium/tree/master/plugins/Satellites/src/gsatellite) contains a lot of external code that has been modified locally
	- used in the [satellite plugin](https://github.com/Stellarium/stellarium/blob/e75b00e6c249747c198fe0e2badd77a4adab9415/plugins/Satellites/src/Satellites.hpp#L56-L57).
	- It should be vendored and then adapted  (Vallado)
	- Even minor changes should receive the vendor treatment: an example in the [Satellite plugin](https://github.com/Stellarium/stellarium/blob/9910a2f05c52d4d9f351ff490c9bc4d99670df1f/plugins/Satellites/README#L61-L63)
- and, of course, how could we forget: the [various ephemeris algorithms](https://github.com/Stellarium/stellarium/tree/master/src/core/planetsephems) (examples are also `jpleph.cpp`, `elp82b.h`, `gust86.h`, `htc20b.c` and `vsop87.c`). 
	- their vendor is [JPL](https://ssd.jpl.nasa.gov/planets/eph_export.html) 
	- some stuff comes from "[Project Pluto](https://www.projectpluto.com/)"
		- see also https://www.projectpluto.com/jpl_eph.htm
		- https://www.projectpluto.com/jpl_eph.htm#eph_differences mentions local modifications due to noon/midnight issues: yet another example where vendor branching might have helped
	- and VSOP ([FTP](ftp://ftp.imcce.fr/pub/ephem/planets/vsop87)).
- [Planet.cpp](https://github.com/Stellarium/stellarium/blob/ba80d33d4bc83d72fc15cca53f798cd9439482cf/src/core/modules/Planet.cpp#L1648).
	- from [SOFA sourcecode](https://www.iausofa.org/) (*Standards Of Fundamental Astronomy*), 
- tons of tools imported in the web version (https://github.com/Stellarium/stellarium-web-engine/tree/master/ext_src)

All these copied artefacts will understandbly be difficult to convert to vendor branching, although possibly not impossible.
But the idea should be that at least the *future* intakes of *other* artefacts go via vendor branching.
Meanwhile someone might one day tackle the task, but it is not urgent, as *"one shouldn't fix what ain't broken"*...

### example: VSOP87 data; IMCC

VSOP87 is outdated, but the approach remains the same for VSOP2013 (as well as JPL).

- long time ago, a manual (and heroical) merge/transform into [sourcecode file](https://github.com/Stellarium/stellarium/blob/v0.21.2/src/core/planetsephems/vsop87.c):
	- from VSOP [FTP](ftp://ftp.imcce.fr/pub/ephem/planets/vsop87)

Such a transformed file is very difficult to update should a change appear in the original. Note that the current VSOP87 artefacts seem to be the ultimate (maybe only) version (and at first sight there were no modifications *- wow, code without bugs...*), later ephemeris iterations seem to take a different approach (eg VSOP2010, VSOP2013 using Chebyshev polynomials rather than elliptic elements). In 2013 (after VSOP2013), a small change happened in VSOP2010; such a change could have been identified with correct vendor branching (but was also [announced](ftp://ftp.imcce.fr/pub/ephem/planets/vsop2010/revision-notice.pdf).

Including the raw data files would be ideal, but a massive overkill with an unacceptable impact on executable size as well as startup time.

A solution could be to use scripts that process the original data files available via ftp, and convert the data files in a form than can be included in Stellarium; this is what very likely occurred when creating [`vsop87.c`](https://github.com/Stellarium/stellarium/tree/master/src/core/planetsephems/vsop87.c): notice how that file is in fact a huge data file with a small executable "appendix". Scripts should be run that "somehow" transform the VSOP data files into an `.hpp` file that is then included in the `vsop87.c` file, that in itself refers to the example Fortran code that will be managed in the vendor branch (see below). Normally, generated files (such as the proposed `.hpp`) should not be versioned, but it would be too heavy to put the burden to recompile those files every time. Instead, the generation should be left to the core Stellarium team. The generated header file should certainly bear a big warning `"THIS IS A GENERATED FILE"` (with sufficient explanation by what script it was generated).

What belongs in the vendor branch of (eg) [VSOP2013](ftp://ftp.imcce.fr/pub/ephem/planets/vsop2013) (e.g. branch AND directory `vendor/IMCCE.FR/ephem/planets/VSOP/2013`) ?

- PDF/Word/text files
- Fortran example code (`.f`)

These files describe formats and algorithms and therefore represent the essential documentation that developers need in order to maintain the transformation scripts and `.C` files, without having to dig for them on the Internet (assuming these will not disappear...). (It is unlikely that these files will change, nevertheless they are managed by an outside entity and therefore should be tracked with a vendor branch.)

**Optionally**, a copy of the data files *could* be stored at [Stellarium-data](https://github.com/Stellarium/stellarium-data/), but we may assume that [IMCCE](https://www.imcce.fr/) (*L’Institut de mécanique céleste et de calcul des éphémérides*) can offer sufficient guarantees to maintain the data for a very long time.

But ... notice the redirect of https://www.imcce.fr/recherche/equipes/asd/calceph/ to https://calceph.imcce.fr/?

https://www.imcce.fr/recherche/equipes/asd/ exposes several libraries:
- https://www.imcce.fr/recherche/equipes/asd/inpop/
- CALCEPH: https://calceph.imcce.fr/ (https://gitlab.obspm.fr/imcce_calceph/calceph)

### JPL

Another typical example is the set of [JPL DExxx development ephemerides](https://ssd.jpl.nasa.gov/planets/eph_export.html), that are accompanied by important documentation *that is to be stored in the vendor branch too*:

- https://ssd.jpl.nasa.gov/ftp/eph/planets/ascii/ascii_format.txt
- https://ssd.jpl.nasa.gov/ftp/eph/planets/fortran/ (complete!) (includes https://ssd.jpl.nasa.gov/ftp/eph/planets/fortran/userguide.txt)
- https://ssd.jpl.nasa.gov/ftp/eph/planets/other_readers.txt

Should any of those "other readers" be used in any way in Stellarium, then these belong in separate vendor branches.

### Using config data from other users

The vendor branch approach could also work for users that want to keep track of other user's configuration data (e.g. Ocular config) or scripts while at the same time apply local changes. However, this works better for file formats that are easily merged because being insensitive to *line numbers*, such as YAML or - even better, but neither are supported by Qt - KVN; a bad example is the (Qt backed) INI numbering format (e.g. [Ocular config files](https://github.com/Stellarium/stellarium/blob/ba80d33d4bc83d72fc15cca53f798cd9439482cf/plugins/Oculars/resources/default_ocular.ini)). An improvement is to use [Qt XML](https://doc.qt.io/qt-6/qtxml-index.html). See also https://www.surfsidemedia.in/post/what-are-some-alternatives-to-ini-files-for-configuration-management.

### Future candidates

- The reference SGP4 implementation from Vallado/Celestrak (https://github.com/CelesTrak/fundamentals-of-astrodynamics). Please see [SGP4](../SGP/README.md).
	- this will prevent having to correct bugs such as "Alpha5" issues.
	- the original code was copy-pasted [here](https://github.com/Stellarium/stellarium/tree/master/plugins/Satellites/src/gsatellite).
- An upcoming Gaia DR3 draft patch by SceneryMC uses explicit references to two external repositories.
See [Gaia DR3 PR](https://github.com/Stellarium/stellarium/pull/4991)... Refers to forked code from
	- Henry Leung (https://github.com/henrysky/stellarium_star_catalogs)
	- "SceneryMC" himself refers to artefacts in his repo (https://github.com/SceneryMC/stellarium_star_catalogs) (which - sic - forks off Leung's...)
	- `parse_hip_catalog.py`
	- `simbad_query_hipsaohdhr.py`
	- `py/geodesic.py`
	- A branch with suggested vendoring has been pushed [here](https://github.com/axd1967/stellarium/tree/PR-4991-with-vendoring) to convert the Gaia DR3 PR to a "vendor compliant" approach; 
	- the vendor directory is [here](https://github.com/axd1967/stellarium/tree/vendor/henrysky/star-catalogs/src/external/stellarium-star-catalogs) and the vendor branch is [here](https://github.com/axd1967/stellarium/tree/PR-4991-with-vendoring/src/external/stellarium-star-catalogs). 
	- the vendor branches were made without the --orphan option (but using the option is better)

## Potential candidates for using vendor branching, other examples

-  Marc van der Sluys' [Constellation lines](https://github.com/MarcvdSluys/ConstellationLines) as a separate Sky Culture
- [time ephemerides](http://timeephem.sourceforge.net/index.php)
- although less likely, copy-pasted snippets from Qt examples *could* be candidates ([example](https://github.com/Stellarium/stellarium/blob/2db52c18bc87aaefa00d3d4a280969349634af8f/src/gui/StelGuiItems.cpp#L352))
- [DASTCOM](https://ssd.jpl.nasa.gov/horizons/manual.html#dastcom): documentation and Fortran code
- API documentation, e.g. for [Horizons API](https://ssd-api.jpl.nasa.gov/doc/horizons_file.html)
- [SPICE](https://naif.jpl.nasa.gov/naif/)
	- https://naif.jpl.nasa.gov/naif/toolkit.html
	- https://naif.jpl.nasa.gov/pub/naif/ (!!)
- [contributed scripts](https://stellarium.org/scripts.html)
	- These are very likely to change over time
	- most of them don't mention where they can be found

Some random googling shows that the vendor branching problem exists in other projects too (e.g. Celestia):

- star catalogs are being corrected after publication (even if they are unlikely to be updated from within Stellarium, so an update might be no more than a basic copy-paste...):
	- [Gaia DR3](stars/hip_gaia3/) (see the [release notes](https://www.cosmos.esa.int/web/gaia-users/archive/release-notes), look for "VERSION 3.2.1 [2023-02-07]")
	- JWST Star Catalog ([documentation](https://jwst-docs.stsci.edu/jwst-observatory-characteristics/jwst-pointing-performance/jwst-guide-stars/jwst-guide-star-catalog-updates))
- [Celestia](http://celestia.simulatorlabbs.com/CelSL/src/celephem/)
- https://github.com/Bill-Gray/jpl_eph/blob/master/jpleph.h
- [Stanford JSOC](http://jsoc.stanford.edu/cvs/JSOC/proj/timed/apps/Attic/jpleph.c?hidecvsroot=1&search=None&hideattic=1&sortby=rev&logsort=date&rev=1.1&content-type=text%2Fvnd.viewcvs-markup&diff_format=h)
- https://apollo.astro.amu.edu.pl/PAD/pmwiki.php?n=Dybol.JPLEph:  
**do notice following phrase:** *"According to JPL fortran asc2eph.f (lines 101-102 and 197-198) I added new lines handling RPT and TPT arrays. "*. This is the typical meta issue that vendor branching tries to solve.
Although some examples above are unlikely to ever change - or be very ephemeral (sic) - the reasoning is always: prevent rather than cure, and exercise a lot, until it becomes second nature. Just keep Murphy's Law in mind...

## Actual example related to the [Satellite Plugin](https://github.com/Stellarium/stellarium/tree/master/plugins/Satellites)

The plugin needs

- Celestrak SGP4 propagator routines as well as TLE data, provided by Celestrak
	- vendor artefacts are [here](../SGP4/vendor/Celestrak/README.md), vendor branch [here](https://github.com/axd1967/vendor-branching/tree/vendor/Celestrak)
- OMM decoding, provided by CCSDS
	- vendor artefacts are [here](../SGP4/vendor/CCSDS/README.md), vendor branch [here](https://github.com/axd1967/vendor-branching/tree/vendor/CCSDS)

## external discussions

### Stellarium

- https://github.com/Stellarium/stellarium/discussions/1856
- https://github.com/Stellarium/stellarium/pull/1906
- https://github.com/Stellarium/stellarium/wiki/Branching-Strategy (defunct but a copy exists)
- https://github.com/Stellarium/stellarium/pull/5151#issuecomment-7493376655

- https://github.com/Stellarium/stellarium/issues?q=vendor_branching
- Maybe https://github.com/Stellarium/stellarium/issues?q=label%3A%22dependencies%22
- https://github.com/Stellarium/stellarium/issues/5170#issuecomment-6446431672
- contributing sky cultures, landscapes, scripts

- https://github.com/CelesTrak/fundamentals-of-astrodynamics/discussions/173
- https://github.com/cpm-cmake/CPM.cmake/discussions/720

