# Vendor branching : a lost art of importing external artefacts?

This project is easier to read via its [The GitHub Pages mode](https://axd1967.github.io/vendor-branching/).

Author: [alex](https://axd1967.github.io/)

*This project is WIP and keeps expanding. I need to refactor it into smaller chunks otherwise it will never get past many people.*

![image](images/xkcd/dependency_2x.png)
> Someday ImageMagick will finally break for good and we'll have a long period of scrambling as we try to reassemble civilization from the rubble. [explainxkcd](https://www.explainxkcd.com/wiki/index.php/2347:_Dependency)

And an interactive one: https://nesbitt.io/xkcd-2347/

---

## TL;DR?

This is not a normal software project. You won't find scripts to solve your problem. This project tries to 

- *explain* the vendor branch pattern
- *demonstrate* and *implement* vendor branches (have a look at the branches in the [sibling projects](FORKING.md) as well as in the "linalg" example lower)
- if you really want to see some code, search in the sibling projects
- this project also [explores the possibility](systems/SUPPORT.md) to include vendor branching in every VCS

Don't know what vendor branching is? Read [this very short Wikipedia paragraph](https://en.wikipedia.org/wiki/Branching_\(version_control\)#Vendor_branching) that explains the concept.

Still here? Read another [Wikipedia paragraph](https://en.wikipedia.org/wiki/Software_rot#Forked_online_forum_example) to find out why it is an important pattern.

> The problem is comparable to people realizing they need tables to run their business. So they think ... *"Spreadsheets, that's what i need!"* And many years later some still don't understand they should have chosen the database path. The brave ones face the challenge to convert spreadsheets to databases. Many will never make the shift.

## A quick example

(Using Git, but any VCS will do.)

Let's say I discovered [single_file_libs](https://github.com/r-lyeh/single_file_libs) and wanted to import a small header file from https://github.com/sgorsten/linalg project to my [linalg](https://github.com/vendor-branching/my-linalg.git) project. 

I will simulate an import (of linalg v2.1) and a vendor drop (of v2.2).

## 1. create vendor structure

Start by recording the vendor metadata in the vendor file.

- This is needed so that collaborators can import newer versions of the vendor artefacts
- It will contain instructions as well as variables to simplify the CLI work (see [here](https://github.com/vendor-branching/my-linalg/blob/master/vendor/sgorten/linalg/VENDOR.md))
- It also prepares the vendor directory.

```
git switch master		# or some task branch if needed
nano $V_VENDOR_VENDOR_FILE 	# initial creation
git commit
```

Create the vendor branch that will track pristine vendor artefacts:

```
git switch --orphan=$V_VENDOR_BRANCH
git commit --allow-empty -m "create vendor structure for $V_VENDOR_REPO"
git switch master
git merge --allow-unrelated-histories --no-ff $V_VENDOR_BRANCH
```
## 2. vendor drop

A **vendor drop** is an *initial or subsequent* import of vendor artefacts.

- As `linalg` is a ("sibling") Git repo, `git subtree add/pull` can be used to import `linalg v2.1`
- We must update the needed vendor version ($V_REF) in the  [VENDOR file](https://github.com/vendor-branching/my-linalg/blob/master/vendor/sgorten/linalg/VENDOR.md).

```
git switch master		# or a task branch. never touch anything in the vendor branch!
nano $V_VENDOR_FILE		# here, update V_REF to define which version must be imported
git commit

git switch $V_VENDOR_BRANCH
git subtree add --prefix=$V_VENDOR_DIR $V_URL $V_REF

git tag $V_TAG
git push --tags $V_VENDOR_BRANCH
git switch master
git merge --no-ff $V_TAG
```

## 3. hack the vendor artefacts

Now you can edit stuff at will in $V_VENDOR_DIR

## 4. updates during the project

Vendor publishes an update? Re-run the vendor drop, this time to import v2.2!
The steps are detailed in the vendor file.

<!--
### 2.1. modify locally (see [this commit](https://github.com/vendor-branching/my-linalg/commit/631d3e3a16e781cddbf258162a66dec7270d6b91))
-->

That's it! The project now is in sync with the latest version of `linalg.h` and contains local edits too.

---

Still interested? For the fine print, continue [here](DETAILS.md).

[This page](systems/SUPPORT.md) discusses the possibility to implement VB support in every VCS.

---

![image](images/xkcd/519px-disclaimer_2x.png)

> You say no human would reply to a forum thread about Tom Bombadil by writing and editing hundreds of words of text, complete with formatting, fancy punctuation, and two separate uses of the word 'delve'. Unfortunately for both of us, you are wrong. [explainxkcd](https://www.explainxkcd.com/wiki/index.php/3126:_Disclaimer)

