# Celestrak VENDOR information

Instructions to import a vendor drop from Celestrak.

Current vendor artefacts:

- gp-data-formats.php
- SGP4 routines

TODO: turn this into a script

## Celestrak URI template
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

## Celestrak SGP4 routines

Here we don't use `git subtree` but extract a selection of what we probably need to have.

URL=https://github.com/CelesTrak/fundamentals-of-astrodynamics

```
git sparse-checkout << HERE
/software
/documentation/*
#/software/cpp
/software/cpp/*SGP4*
/*
!/*/
HERE
```

And merge to master.

Keep an eye on https://github.com/CelesTrak/fundamentals-of-astrodynamics/issues?q=label%3AC%2B%2B
