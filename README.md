# Vendor branching : importing external artefacts in a smarter way than only via copy-pasta

The GitHub Pages mode is easier to read: https://axd1967.github.io/vendor-branching/  

Author: [alex](https://axd1967.github.io/)

*This project is WIP and keeps expanding. I need to refactor it into smaller chunks otherwise it will never get past many people.*

![image](images/xkcd/dependency_2x.png)
> Someday ImageMagick will finally break for good and we'll have a long period of scrambling as we try to reassemble civilization from the rubble. [explainxkcd](https://www.explainxkcd.com/wiki/index.php/2347:_Dependency)

And an interactive one: https://nesbitt.io/xkcd-2347/

---

## TL;DR?

This is not a normal software project. You won't find scripts to solve your problem. This project tries to 

- *explain* the vendor branch pattern
- *demonstrate* and *implement* vendor branches (have a look at the branches in the [sibling projects](FORKING.md))
- if you really want to see some code, search in the sibling projects

Don't know what vendor branching is? Read [this very short Wikipedia paragraph](https://en.wikipedia.org/wiki/Branching_\(version_control\)#Vendor_branching) that explains the concept.

Still here? Read another [Wikipedia paragraph](https://en.wikipedia.org/wiki/Software_rot#Forked_online_forum_example) to find out why it is an important pattern.

> The problem is comparable to people realizing they need tables to run their business. So they think ... *"Spreadsheets, that's what i need!"* And many years later some still don't understand they should have chosen the database path. The brave ones face the challenge to convert spreadsheets to databases. Many will never make the shift.

## A quick example

(Using Git, but any VCS will do)

Let's say we discovered [single_file_libs](https://github.com/r-lyeh/single_file_libs) and wanted to import a small header file from https://github.com/sgorsten/linalg project to my [linalg](https://github.com/vendor-branching/my-linalg.git) project. 

We will simulate an import (of v2.1) and a vendor drop (of v2.2).

## 1. one-time: import the vendor

### 1.1 create vendor structure

Note: variables to simplify the CLI work are [here](https://github.com/vendor-branching/my-linalg/blob/master/vendor/sgorten/linalg/VENDOR.md). This "VENDOR" file will become part of the vendor import process as it must document the vendor metadata.

```

git switch --orphan=$V_VENDOR_BRANCH
git commit --allow-empty # -m "create vendor $V_VENDOR_REPO"
```

### 1.2. initial import of the artefacts

As `linalg` is a ("sibling") Git repo, we can use `git subtree` to import v2.1

```
git subtree add --prefix=$V_LOCAL_VENDOR_DIR $V_URL $V_REF
git tag $V_TAG
git push --tags $V_VENDOR_BRANCH
```

### 1.3. record vendor information

This is needed so that collaborators can import newer versions of the vendor artefacts

```
git switch master
git merge --allow-unrelated-histories --no-ff $V_TAG
switch -c master
create/edit VENDOR.md
```

## 2. updates during the project

### 2.1. modify locally (see [this commit](https://github.com/vendor-branching/my-linalg/commit/631d3e3a16e781cddbf258162a66dec7270d6b91))

```
edit vendor/sgorten/linalg/linalg.h 	# this is $V_LOCAL_VENDOR_DIR/linalg.h
commit tag etc
```

### 2.2. perform a vendor drop (=update)

In this case, we will import v2.2

Don't forget to consult the [VENDOR file](https://github.com/vendor-branching/my-linalg/blob/master/vendor/sgorten/linalg/VENDOR.md) and update the version.

```
git switch $V_VENDOR_BRANCH
git subtree pull --prefix=$V_LOCAL_VENDOR_DIR $V_URL $V_REF 	# (which is now v2.2)
git switch master
git merge $V_REF
```

That's it! The project now is in sync with the latest version of `linalg.h` and contains local edits too.

---

Still interested? For the fine print, continue [here](DETAILS.md).

---

![image](images/xkcd/519px-disclaimer_2x.png)

> You say no human would reply to a forum thread about Tom Bombadil by writing and editing hundreds of words of text, complete with formatting, fancy punctuation, and two separate uses of the word 'delve'. Unfortunately for both of us, you are wrong. [explainxkcd](https://www.explainxkcd.com/wiki/index.php/3126:_Disclaimer)

