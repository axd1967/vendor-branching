# Vendor Branching using XXX

<!--
	TODO: looks like there is a need for a separate VENDOR.sh template.
-->

<!-- 
	1. copy as a new page systems/XXX.md
	2. replace XXX with your favourite VCS name: CVS, SVN, ... 
	3. to include this in the vendor-branch project, use https://github.com/axd1967/vendor-branching as an example vendor drop

	A VENDOR file should define at least following similar variables:
`	
	REPO=vendor-branching
	VENDOR=axd1967/$REPO
	URL=https://github.com/$VENDOR

	###############################################################
	# a vendor drop script file might simplify life of fellow developers and could probably also use these:

	# one of https://github.com/axd1967/vendor-branching/tags ...
	VERSION=`read -p 'which version do you want to import? ' VERSION` # vb-gt/v/3.1

	LOCAL_VENDOR_DIR=vendor/$VENDOR
	VENDOR_BRANCH=vendor/$VENDOR/source # to distinguish from $VENDOR/contrib branches
	TAG=vendor/$VENDOR/$VERSION

	# use this if you plan an alien vendor drop (the "poor man's" approach)
	ZIPFILE=$VERSION.zip
	ZIPFILE_URL=$URL/archive/refs/heads/$ZIPFILE
`
	# and possibly
	LOCAL_ROOT=(root of repo)

	###############################################################
	# example vendor scripts can be found at:

	# https://gitlab.com/axd/vendor-branching/-/blob/master/vendor/vendor-branching/VENDOR.sh?ref_type=heads
	# https://chiselapp.com/user/axd/repository/vendor-branching/file?name=vendor/axd1967/vendor-branching/VENDOR.sh&ci=tip

	###############################################################
	# if you want to go deeper, also include SBOM info (see [NOTES](NOTES.md))

-->

The following sequence is almost identical for creating as well as updating a vendor and could serve as a compact generic checklist too.

<!-- remove sections that might not apply --> 

## . switch to vendor branch

```
# create (if possible orphan) or switch to vendor branch
switch --orphan $VENDOR_BRANCH
switch --create $VENDOR_BRANCH
switch $VENDOR_BRANCH
```

For the "why" of the orphan branch, see the [Git page](GIT.md).

## . empty vendor directory

```
cd $LOCAL_VENDOR_DIR
rm -rfI * # be careful...
```

## .. "sibling" vendor drop (i.e. vendor uses XXX)

<!-- using `git subtree` as example. Maybe XXX does not have similar provision, the "alien" drop might be the alternative -->
```
git subtree add / pull --prefix=$LOCAL_VENDOR_DIR $URL $VERSION
```

## .. "alien" vendor drop (vendor does not use XXX)

```
wget $ZIPFILE_URL
unzip $ZIPFILE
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
merge $VENDOR_BRANCH
handle conflicts...
```

## . update VENDOR file in the vendor directory

```
edit $LOCAL_VENDOR_DIR/VENDOR.md # (unless VENDOR.sh runs the vendor drop)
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

