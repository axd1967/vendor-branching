# Vendor Branching using VCS_XXX

<!--
	TODO: looks like there is a need for a separate VENDOR.sh template.
-->

<!-- 
	1. copy as a new page systems/XXX.md
	2. replace XXX with your favourite VCS name: CVS, SVN, ... 
	3. to include this in the vendor-branch project, use https://github.com/axd1967/vendor-branching as an example vendor drop with the following variables as starting points

-->
	A VENDOR file should define at least following variables or similar info:
```
# (The `export V_` prefix allows `env|grep V_`)
# (The default vaules should allow you to create a vendor branch of this project)
`	
# METADATA

export V_VENDOR=axd1967
export V_REPO=vendor-branching
export V_VENDOR_REPO=$V_VENDOR/$V_REPO
export V_URL=https://github.com/$V_VENDOR/$V_REPO

###############################################################
# a vendor drop script file might simplify life of fellow developers and could probably also use these:
`
###############################################################
# when you already use Git

git ls-remote $V_URL 

read -p 'select a ref to import: ' V_REF

###############################################################
# use this if you plan an alien vendor drop (the "poor man's" approach)
# - if you don't use Git
# - or are using Git but still want to try an alien vendor drop

# navigate to 
# https://github.com/axd1967/vendor-branching/tags
# https://github.com/axd1967/vendor-branching/branches

export V_ZIPFILE_URL=$V_URL/archive/$V_REF.zip

###############################################################
# define some more variables

export V_LOCAL_VENDOR_DIR=vendor/$V_VENDOR/$V_REPO
export V_VENDOR_BRANCH=vendor/$V_VENDOR/$V_REPO/source # to distinguish from $VENDOR/contrib branches

read -p 'how do you want to tag this drop? (eg vendor/$V_VENDOR/$V_REPO/$V_REF) ' V_TAG

# and possibly
export V_LOCAL_ROOT=(root of repo)

###############################################################
# example vendor scripts can be found at:

# https://gitlab.com/axd/vendor-branching/-/blob/master/vendor/vendor-branching/VENDOR.sh?ref_type=heads
# https://chiselapp.com/user/axd/repository/vendor-branching/file?name=vendor/axd1967/vendor-branching/VENDOR.sh&ci=tip

###############################################################
# if you want to go deeper, also include SBOM info (see [NOTES](NOTES.md))

###############################################################
# a vendor file should also list the successive vendor drops because that information is not available to someone not using the same VCS
#
```

The following sequence is almost identical for creating as well as updating a vendor and could serve as a compact generic checklist too.

<!-- remove sections that might not apply --> 

## . switch to vendor branch

```
# create (if possible orphan) or switch to vendor branch
switch --orphan $VENDOR_BRANCH
switch --create $VENDOR_BRANCH
switch $VENDOR_BRANCH
```

For the "why" of the orphan branch, see the [Git page](GIT.md). FIXME: get rid of Git references in the template

## . empty vendor directory

```
cd $LOCAL_VENDOR_DIR
rm -rfI * # be careful... make sure to cmpletely empty the vendor dir.
```

## .. "sibling" vendor drop (i.e. vendor uses XXX)

<!-- using `git subtree` as example. Maybe XXX does not have similar provision, the "alien" drop might be the alternative -->
```

# first drop
git subtree add --prefix=$V_LOCAL_VENDOR_DIR $V_URL $V_REF

# successive drops...
git subtree pull --prefix=$V_LOCAL_VENDOR_DIR $V_URL $V_REF
```

## .. "alien" vendor drop (vendor does not use XXX)

```
wget $V_ZIPFILE_URL
unzip $V_ZIPFILE
#etc
```

Rename the directory if it contains version names!

## . commit - tag - publish the vendor branch

```
commit $VENDOR_BRANCH
tag $VENDOR_BRANCH $TAG
push $VENDOR_BRANCH
push $TAG
```

## . switch to your task branch

```
switch <taskbranch>
```

## . merge vendor branch

Note: this is the step where things could get hairy or even ugly, when the vendor does lot's of refactoring, renaming, etc.

```
merge $V_VENDOR_BRANCH
handle conflicts...
```

## . update VENDOR file in the vendor directory

```
edit $V_LOCAL_VENDOR_DIR/VENDOR.md # (unless VENDOR.sh runs the vendor drop)
```

`VENDOR.md` could also be a `VENDOR.sh` file that executes a vendor drop. 
As the next vendor drops are similar, a script is recommended! 
See examples for

- [Git](https://gitlab.com/axd/vendor-branching/-/blob/master/vendor/vendor-branching/VENDOR.sh)
- [Fossil](https://chiselapp.com/user/axd/repository/vendor-branching/file?name=vendor/axd1967/vendor-branching/VENDOR.sh)


## . tweak vendor code

```
hack away
```

## . merge to main branch

```
switch main
merge task branch
```

## . publish
```
push main branch
```

# Notes (if any)

- Monitor changes to [this template page](https://github.com/axd1967/vendor-branching/blob/master/systems/TEMPLATE.md) so that you can apply the changes to your page.

## todo

How to deal with vendors that were initially copy-pasted without using the VB pattern

