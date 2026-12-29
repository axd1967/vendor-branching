# Vendor Branching using Git

The following sequence is almost identical for creating as well as updating a vendor.

```
export V_VENDOR=axd1967
export V_REPO=vendor-branching
export V_VENDOR_REPO=$V_VENDOR/$V_REPO
export V_URL=https://github.com/$V_VENDOR/$V_REPO

git ls-remote $V_URL 
read -p 'select a ref to import: (without /refs/*/ if using git subtree) ' V_REF

export V_LOCAL_VENDOR_DIR=vendor/$V_VENDOR/$V_REPO
export V_VENDOR_BRANCH=vendor/$V_VENDOR/$V_REPO/source # to distinguish from $VENDOR/contrib branches

read -p 'how do you want to tag this drop? (eg vendor/$V_VENDOR/$V_REPO/$V_REF) ' V_TAG

```

## . switch to vendor branch

Tip: use a separate worktree for vendor branch manipulations

```
git switch --orphan=$V_VENDOR_BRANCH
# if you used the orphan option tro create the branch, you will notice that at this point your project directory is now empty
# The vendor branch is initially unrelated to your own repository, therefore it must start as an orphan

# only for the first commit: Git requires an empty commit
git commit --allow-empty # -m "create vendor $V_VENDOR_REPO"
```


## .. "sibling" vendor drop (vendor exposes Git repo)

```
# create vendor
git subtree add --prefix=$V_LOCAL_VENDOR_DIR $V_URL $V_REF

# update vendor
git subtree pull --prefix=$V_LOCAL_VENDOR_DIR $V_URL $V_REF
```

Notes
- `git subtree` does not remember the vendor information, so that must be recorded in the upcoming VENDOR file. Also, '.' cannot be used as prefix.
- do not use `--squash`

## .. "alien" vendor drop (vendor does not expose Git repo)

```
cd $LOCAL_VENDOR_DIR
git ls-files -z | xargs -0 rm -f

wget $V_ZIPFILE_URL
unzip etc
git add -A -f
```

https://github.com/MidnightBSD/src/wiki/Git#vendor-branches has several tips to improve vendor handling

## . commit & tag the vendor branch

```
# only if you didn't use `git subtree`:
git commit # -m "import vendor XXX version YYY"

# tag
git tag $V_TAG $V_VENDOR_BRANCH
git push --follow-tags $PROJECT_REMOTE $V_TAG
git push $PROJECT_REMOTE $V_VENDOR_BRANCH
```

## . switch to task branch

```
git switch taskbranch
```

## . merge vendor branch

Unfortunately the integration is where things can become ugly. That's why you should do this in a task branch.

```
git merge --allow-unrelated-histories --no-ff $V_TAG
```

`--allow-unrelated-histories` otherwise first vendor merge won't work.
Use the vendor tag. It makes the vendor drop explicit.

Notice how the log shows how the orphan branch rejoined the main branch. This can best be seen in the [network page of the GitLab fork](https://gitlab.com/axd/vendor-branching/-/network/master?ref_type=heads).
- do not squash or rebase

## . update VENDOR file

```
edit VENDOR.md
```

Remember to mention at the very least the vendor URL 

Often, a script (even if more hairy) might be better to suit the future developer that will have to perform a new vendor drop.
You can find an actual Git example in the GitLab fork on [this page](https://gitlab.com/axd/vendor-branching/-/blob/master/vendor/vendor-branching/VENDOR.sh).


## . tweak vendor code

```
hack away
```

## . merge to main branch

```
switch main
merge task branch
```

# Various Git notes

## What about Git submodules?

Disclaimer: Personally I have never used them, and the Internet is not recomforting. But they do deserve a study.

Submodules are a bit hairy to deal with; the concept feels heavy.

To expand further.

- https://stackoverflow.com/questions/31871888/what-goes-wrong-when-using-git-worktree-with-git-submodules
- note that the Git SCM book also explains [submodules](https://git-scm.com/book/en/v2/Git-Tools-Submodules) as a solution to the vendor branching issue: *"The issue with copying the code into your own project [without using submodules] is that any custom changes you make are difficult to merge when upstream changes become available."*.
- https://git-scm.com/docs/gitsubmodules
- https://git-scm.com/docs/git-submodule
- https://git-scm.com/docs/gitmodules
- https://github.com/git/git/blob/master/Documentation/user-manual.adoc#submodules
- https://gitprotect.io/blog/managing-git-projects-git-subtree-vs-submodule/
- https://github.com/apenwarr/git-subtrac mentions issues when using subtree

## Dealing with trailing whitespace

- see also "Formatting and Whitespace" at https://git-scm.com/book/en/v2/Customizing-Git-Git-Configuration

Git tips (TO CONFIRM and maybe to move out of this file):

- make file renaming a separate Git commit; see also https://blog.palantir.com/renaming-and-deep-directory-hierarchies-in-git-f8e96d5e39a9
- a Git trick to go to GIT_ROOT:  cd `git rev-parse --show-toplevel` 
- gitignore rules should relate to project files only, not developer habits. e.g. a `[Dd]esktop.ini` pattern does belongs in `~/.gitignore`
- check your current global/local/worktree whitespace handling
```
	git config --get-all --show-origin core.whitespace

	# optionally:
	git config --global core.whitespace trailing-space,-space-before-tab,indent-with-non-tab,cr-at-eol
```
- optionally, enable your repo's pre-commit hook (it checks for various whitespace issues. See also ``git help hooks``

## ...and platform end of line issues

*TODO: replace with ``.gitattributes`` ?*

- check line ending handling

```
	git config --get-all --show-origin core.autocrlf # empty == 'false'
	git config --get-all --show-origin core.safecrlf # empty == 'false'
	git config --get-all --show-origin core.eol # empty = 'native'
```

- make sure...
- as a **Windows** developer, that CRLF is converted to LF when comitting:

```
	$ git config --global core.autocrlf true
```

- as a **Linux** dev, ensure that

```
	git config --global core.autocrlf input
```

See also

- `git help config`
- https://git-scm.com/book/en/v2/Customizing-Git-Git-Configuration
- https://github.com/progit/progit2/issues/2109
- https://adaptivepatchwork.com/2012/03/01/mind-the-end-of-your-line/
- https://docs.github.com/en/get-started/git-basics/configuring-git-to-handle-line-endings

---

## todo

- https://github.com/thejoshwolfe/git-vendor
	- a script to automate vendor branching
	- an interesting and extensive discussion of alternatives: makes a comparison with 
		- submodules, 
		- subtree, 
		- [brettlangdon's git-vendor](https://github.com/brettlangdon/git-vendor) (dead?)
	- can the `subdir` option deal with large vendors?
	- maybe too complicated?
	- **but... it looks orphaned. a typical (and ironic) issue**
- git lfs
- `git subtree`:
	- https://apenwarr.ca/log/20090430-a-new-alternative-to-git-submodules-git-subtree
	- https://github.com/git/git/blob/master/contrib/subtree/git-subtree.adoc
	- https://david.rothlis.net/vendor-branch/
	- https://www.atlassian.com/git/tutorials/git-subtree
- https://github.com/git/git/blob/acba8bf9753134d9bde89f94369f775838a8c5fe/Documentation/technical/unit-tests.adoc?plain=1#L92-L94
- how to correctly vendor drop: search for "vendor" at https://github.com/git/git/blob/master/Documentation/git-rm.adoc#using-git-add--a ; see also ``git help git-rm`` for details. *Do notice BTW that the concept is mentioned in Git*.
- https://git-man-page-generator.lokaltog.net/

---

https://sfconservancy.org/GiveUpGitHub/
https://giveupgithub.org/
https://en.wikipedia.org/wiki/Embrace,_extend,_and_extinguish

