# Celestrak VENDOR information

Instructions to import a vendor drop from Celestrak.

Current vendor artefacts:
- gp-data-formats.php

TODO: turn this into a script

```
TASK_BRANCH=`pwd`

VENDOR=Celestrak
LOCAL_VENDOR_DIR=vendor/Celestrak
VENDOR_BRANCH=vendor/$VENDOR/artefacts
TAG=`read -p 'how do you want to tag this vendor drop? vendor/$VENDOR/' TAG; echo $TAG`
VENDOR_TAG=vendor/$VENDOR/$TAG

GIT_ROOT=`git rev-parse --show-toplevel`

# vendor drop all artefacts

git switch $VENDOR_BRANCH
cd $LOCAL_VENDOR_DIR
rm -rfI * # confirm by user

## 1. data formats
URL_DATAFORMATS=https://celestrak.org/NORAD/documentation/gp-data-formats.php

# convert data formats file (HTML) to simple text file
wget $URL_DATAFORMATS | html2text -style pretty > gp-data-formats.md

#####################################################
# commit all artefacts
git add -A -f
git commit # let user decide on commit message

# tag
git tag $TAG $VENDOR_BRANCH

# merge vendor drop

cd $GIT_ROOT
git switch $TASK_BRANCH
git merge --allow-unrelated-histories --no-ff $VENDOR_TAG # or $VENDOR_BRANCH

```

