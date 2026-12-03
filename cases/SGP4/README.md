# SGP4 forks

From https://orbitalradar.com/glossary/sgp4:
> SGP4 is **the standard algorithm** that turns a [deprecated, now OMM] TLE into a satellite's predicted position at any moment, modelling Earth's oblateness, atmospheric drag and lunisolar effects. Nearly every tracking app and screening system runs it — with typical kilometre-scale accuracy that degrades as the TLE ages.

See also [Wikipedia](https://en.wikipedia.org/wiki/Simplified_perturbations_models)

The picture that appears is that many developers try to re-invent the warm water (or copy-paste): see

- https://github.com/CelesTrak/fundamentals-of-astrodynamics/discussions/173
- https://github.com/DigitalArsenal/spacedatastandards.org/issues/5
- https://github.com/DigitalArsenal/spacedatastandards.org/issues/3

**As a result, new developers are overwhelmed by implementations that try to call themselve a reference.** Which one should we use? Shall we fork *that one*?

Forks are flooding the Internet and each vendor tries to position them as *THE* source. They create a dependency that could be fatal once they disappear. (See the [KIK case](../../README.md).)

Also, CCSDS is actually promoting copy-pasta: [this page](https://spacedatastandards.org/#/schemas/OMM) invites to *download* artefacts, while the better way would be to run a minimal/modified vendor drop from [CCSDS GitHub](https://github.com/DigitalArsenal/spacedatastandards.org).

Note: https://spacedatastandards.org is a GitHub pages site from https://github.com/DigitalArsenal/spacedatastandards.org

I'm beginning to understand why: the original code was [published](https://celestrak.org/publications/) in a format ([PDF](https://celestrak.org/NORAD/documentation/spacetrk.pdf)) (1988) that was the norm back then but is not easy to ingest in software, so many developers went their way with the paper. The [update](https://celestrak.org/publications/AIAA/2006-6753/) (2006) mentions this flurry of new versions. **Nowadays the "reference" [Vallado's](https://github.com/CelesTrak/fundamentals-of-astrodynamics/) can be ingested by more efficient means than just copy-pasting.**

To avoid forking off so far that updates in Vallado's require manual labour, a suggested approach is to use [Vendor Branching](../../README.md). The hard part - should you accept the mission - is to rip out your own code and start over from Vallado's. BUT ... not by simply copy-pasting code.

If you think of writing an SGP propagator, please consider the [VB approach](../../README.md).

The approach is documented [here](vendor/README.md). It shows vendor drops from

- Celestrak
	- query definition
- CCSDS OMM
	- OMM documentation
	- OMM format definition
	- OMM parsers/decoders

Both cases are nontrivial vendor drops even if they are exposed as Git repositories:

- from Celestrak, the query format is vendor dropped from an HTML page.
- from CCSDS, a partial alien vendor drop is performed because the entire repo is too large.

Maybe this approach will also encourage users to explore the later models (SGP8/SDP8).

Bugs and contributions should be discussed [there](https://github.com/CelesTrak/fundamentals-of-astrodynamics) (and please read their [CONTRIBUTING](https://github.com/CelesTrak/fundamentals-of-astrodynamics/blob/main/CONTRIBUTING.md)).

Note that SGP4 users might also have the need to decode OMM (successor to the deprecated TLE) data. SDS provides the routines needed to decode such data, and either the VB approach *or a package manager* should be used to decode that data.

GitHub forks should be safe as long as they keep merging...

- https://github.com/CelesTrak/fundamentals-of-astrodynamics/network

But they too have to be merged somehow in their own project, and that's where Vendor Branching kicks in. Unknowingly, users modifying their version *are actually using the VB approach* because their vendor branch is no more than the remote branch.

## Celestrak: the SGP4 reference

- [Celestrak.org](https://celestrak.org/) provides TLE data
- the [Celestrak GitHub repository](https://github.com/CelesTrak/fundamentals-of-astrodynamics) provides SGP4 (and other) routines.

At least for the small fish, I'd say. I cannot imagine [SPICE](https://naif.jpl.nasa.gov/naif/toolkit.html), [STK](https://en.wikipedia.org/wiki/Systems_Tool_Kit), NORAD or USAF even taking the slightest notice of the VB approach...

But even [this Celestrak publication](https://celestrak.org/publications/AIAA/2006-6753/AIAA-2006-6753.zip) is already a first invitation to go copy-pasting. BTW - it is unclear how it relates to the [GitHub version](https://github.com/CelesTrak/fundamentals-of-astrodynamics/tree/main/software). **It is different**, for sure; so maybe Celestrak's GitHub could be made the reference and outdated documents removed. In other words, when publishing code, use a VCS (Git is highly recommended...), not a file format. The various copies should be centralised somehow.

Note that I'm not a scientist and have participated in one single academic paper only (as an associated developer), so I might not fully understand the "paper" community.

## The Celestrak URI template

Celestrak explains how to query its database at https://celestrak.org/NORAD/documentation/gp-data-formats.php under the heading "The Implementation".
This is a valuable file that should be vendored as it documents the interface and can change. An example of this can be found in this repo under [SGP4 related vendors](cases/SGP4/vendor/README.md).

## TLE/OMM decoders of SDS

TLE data is a major data source for SGP4.

SDS provide the schema as well as decoders for various formats that replace the legacy TLE format. Therefore, if possible, use the VB approach rather than bluntly copy-paste their artefacts.

See also

- https://celestrak.org/NORAD/documentation/gp-data-formats.php
- https://github.com/DigitalArsenal/spacedatastandards.org
- https://ccsds.org/publications/moims/
- https://github.com/DigitalArsenal/spacedatastandards.org/issues/33

- upcoming SDS's [OMM schema](https://spacedatastandards.org/#/schemas/OMM)
	- https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/src/
	- https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/dist/OMM
	- OTOH SDS will not go away soon... so maybe no immediate need for panic. But a vendor drop can also highlight *changes* that might have impact elsewhere in your project
	- what works for now: 
		- 62M: `git clone --no-checkout --verbose --shallow-submodules --single-branch --filter=blob:none -o da/sds/gh https://github.com/DigitalArsenal/spacedatastandards.org`
		- but inflates to 2.3G (without .gitmodules)
		- `git clone -o da/sds/gh-wiki https://github.com/DigitalArsenal/spacedatastandards.org.wiki.git wiki`
	- more links...
		- WASM: https://webassembly.github.io/spec/core/index.html
		- https://github.com/WebAssembly/wasi-sdk
		- https://webassembly.fr/en/
		- https://doc.qt.io/qt-6/wasm.html
		- https://algodaily.com/lessons/compiling-c-to-wasm-14b05d27
		- https://github.com/google/flatbuffers, https://flatbuffers.dev/

## Issues raised in other projects

- https://github.com/tudat-team
	- https://github.com/tudat-team/tudat-resources/issues/11
	- https://github.com/orgs/tudat-team/discussions/120#discussioncomment-16881205
	- https://github.com/orgs/tudat-team/discussions/120#discussioncomment-19352150
- https://www.projectpluto.com/sat_code.htm = https://github.com/Bill-Gray/sat_code
	- see also https://github.com/CelesTrak/fundamentals-of-astrodynamics/discussions/173#discussioncomment-19186803
- https://pypi.org/project/sgp4/ = https://github.com/brandon-rhodes/python-sgp4/ 
	- compare to https://github.com/CelesTrak/fundamentals-of-astrodynamics/tree/main/software/python
	- https://github.com/brandon-rhodes/python-sgp4/discussions/176#discussion-11217270
	- https://github.com/karlhillx/python-sgp4

## TODO

- https://github.com/csete/gpredict
	- https://github.com/csete/gpredict/tree/master/src/sgpsdp refers to the - guess what - dead link http://leonardo.spidernet.net/Copernicus/22420
- https://tracksat.space/
- https://hawklogicsystems.com/tools/ground-track (explicit references to Vallado)
- https://stltracker.github.io/
	- https://github.com/stltracker/stltracker.github.io
- https://orekit.org/ = https://gitlab.orekit.org/orekit/orekit
- https://github.com/dnwrnr/sgp4/
- https://github.com/ssmichael1/satkit
- https://github.com/shashwatak/satellite-js

- https://pypi.org/search/?q=sgp4&o=-created&c=Topic+%3A%3A+Scientific%2FEngineering+%3A%3A+Astronomy
- https://pypi.org/search/?q=OMM&o=-created&c=Topic+%3A%3A+Scientific%2FEngineering+%3A%3A+Astronomy
- https://pypi.org/search/?q=satellite&o=-created&c=Topic+%3A%3A+Scientific%2FEngineering+%3A%3A+Astronomy

-  https://rhodesmill.org/skyfield/earth-satellites.html -> https://github.com/skyfielders/python-skyfield/

- [Wikipedia](https://en.wikipedia.org/wiki/Simplified_perturbations_models) also mentions revisions of the models.

## Probably dead... 

- https://www.movingsatellites.com/e_gps.html
- https://github.com/aholinch/sgp4 (dead? https://github.com/aholinch/sgp4/issues/9)
- https://github.com/magnific0/SGP4 (dead, see https://github.com/magnific0/SGP4/issues/1)

Think vendor branching is difficult? Eat [this](https://www.refontelearning.com/blog/tle-to-omm-six-digit-catalog-migration)!

