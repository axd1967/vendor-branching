This is an example that imports various SGP4 related vendors: Celestrak anc CCSDS.

In a first iteration, we focus on the artefacts that should be imported.

Both cases are nontrivial vendor drops even if they are exposed as Git repositories:

- from Celestrak, the query format is vendor dropped from an HTML page.
- from CCSDS, a partial alien vendor drop followed by some stripping is performed because the entire repo is too large.

Each vendor has its own VENDOR.md file.

## Celestrak

Celestrak artefacts to vendor:

- query definition
- the SGP4 routines (that corrected - for example - the alpha5 bug a while ago)

## CCSDS OMM

(TODO)

Note: https://spacedatastandards.org is the GitHub pages site of https://github.com/DigitalArsenal/spacedatastandards.org.

This case is focused on SGP4 + C++, which needs OMM data.

Although CCSDS exposes a Git repo, we need only a subset. What we need to vendor are:

- OMM documentation
- OMM format definition

## TLE/OMM decoders of SDS

- OMM XML parsers/decoders

TLE data is a major data source for SGP4.

SDS provide the schema as well as decoders for various formats that replace the legacy TLE format. Therefore, if possible, use the VB approach rather than bluntly copy-paste their artefacts directly into your source tree. Instead, **merge** to your source tree and adapt.

---

See also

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

