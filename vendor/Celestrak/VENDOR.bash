#!/bin/bash

# this is an example VENDOR script that is used to create a specific vendor drop
# it is an elaborated example of automating a vendor drop
#
set -e
set -x
set -u

VERSION=${1:-`read -p "vendor drop tag: " VERSION && echo $VERSION`}
echo $VERSION

REPO=vendor-branching
VENDOR=Celestrak/$REPO
URL=https://github.com/$VENDOR
URL=https://celestrak.org/NORAD/documentation/gp-data-formats.php

TAG=vendor/$VENDOR/$VERSION

LOCAL_ROOT=`fossil info | awk '/^local-root:/ {print $2}'`
VENDOR_BRANCH=vendor/$VENDOR # FIXME: rename to include suffix /source
LOCAL_VENDOR_DIR=$LOCAL_ROOT/vendor/$VENDOR

# retrieve whatever branch we currently are on
CURRENT_TASK_BRANCH=`fossil branch current`

# just avoid the vendor branch! but is this actually needed?
if [ "$CURRENT_TASK_BRANCH" = "$VENDOR_BRANCH" ] ; then
	echo "please switch to a task branch different from " $VENDOR_BRANCH >&2
	exit 1
fi

# switch to vendor branch
# FIXME  abort when worktree is not clean !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
fossil update $VENDOR_BRANCH

# import zipfile from GitHub
ZIPFILE=$URL/archive/refs/heads/$VERSION.zip

# grmpffff
TMP=$(mktemp -d /tmp/fossil-$REPO-XXX)
pushd $TMP
wget $ZIPFILE
unzip $VERSION.zip

rm -rf $LOCAL_VENDOR_DIR
mv $TMP/$REPO-$VERSION $LOCAL_VENDOR_DIR
popd
rm -rf $TMP

fossil addremove --dotfiles

# commit & tag
fossil commit --tag $TAG -m "import $TAG"

# switch back

fossil update $CURRENT_TASK_BRANCH

# merge to task branch; if error, let user resolve the rest
deal_with_it() {
cat << HERE

*** Merge failed. Steps to run:
- Resolve merge issues or run "git merge --abort"

HERE
fossil status
}

trap 'deal_with_it' ERR
fossil merge $TAG
fossil commit # let user decide on commit message

cat << HERE

Vendor drop ok: $VERSION imported as $TAG

Still to do:
- merge to trunk

HERE

fossil status

