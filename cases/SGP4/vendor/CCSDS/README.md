# CCSDS as vendor

The Consultative Committee for Space Data Systems ([CCSDS](https://ccsds.org/)) is a multi-national forum for the development of communications & data systems standards for spaceflight.

https://ccsds.org/publications/moims/
https://ccsds.org/publications/allpubs/entry/3073/

The [GitHub CCSDS repo](https://github.com/DigitalArsenal/spacedatastandards.org/) is a huge (monorepo?) that seems to be focused on WASM.
However, to implement an SGP4 app, only a subset of that repo is needed:

- [ ] OMM documentation
- [x] OMM format definition
- [x] OMM XML parsers/decoders

Relevant pages

- https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/dist/OMM
- https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/lib/cpp/OMM  - for flatbuffer use?
- https://github.com/DigitalArsenal/spacedatastandards.org/blob/main/schema/OMM/main.fbs
- https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/src/cpp
	 - contain the core converters
- https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/wasm/fixtures
- https://ccsds.org/publications/moims/entry/3073/ (502x0b3e2tc11.pdf)

Artefacts to import:
NOTE: I'm not familiar with what exactly needs to be used, so this is a bit of a guesswork.
The essence is: import what you need for your implementation, even if it is not directly compilable.

filter https://github.com/DigitalArsenal/spacedatastandards.org/tree/main/ :

```
git sparse-checkout << HERE
!/*
dist/OMM/OMM.cpp*
schema/OMM/*
src/cpp/*
src/cpp/include/ccsds/navigation/omm*
src/cpp/include/ccsds/*.h
wasm/fixtures/omm*
#test/*
test/fixtures/prod/expected/p7*
#!/*/
HERE
```

## TLE/OMM decoders of SDS

TLE data is a major data source for SGP4.

- [ ] artefacts: todo

---

See also

- https://github.com/DigitalArsenal/spacedatastandards.org/issues/33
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

Note: CCSDS is actually promoting copy-pasta: [this page](https://spacedatastandards.org/#/schemas/OMM) invites to *download* artefacts, while the better way might be to run a minimal/modified vendor drop from [CCSDS GitHub](https://github.com/DigitalArsenal/spacedatastandards.org).

