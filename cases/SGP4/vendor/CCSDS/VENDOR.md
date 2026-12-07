## vendor: CCSDS

ORG=DigitalArsenal
REPO=spacedatastandards.org
URL=https://github.com/$ORG/$REPO
LOCAL_VENDOR_DIR=/cases/SGP4/vendor/CCSDS
VENDOR_BRANCH=vendor/CCSDS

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

## vendor: SDS

URL=https://ccsds.org/publications/moims/entry/3073/

