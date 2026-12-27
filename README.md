# Vendor branching : importing external artefacts in a smarter way than only via copy-pasta

The GitHub Pages mode is easier to read: https://axd1967.github.io/vendor-branching/  

Author: [alex](https://axd1967.github.io/)

*This project is WIP and keeps expanding. I need to refactor it into smaller chunks otherwise it will never get past many people.*

![image](images/xkcd/dependency_2x.png)
> Someday ImageMagick will finally break for good and we'll have a long period of scrambling as we try to reassemble civilization from the rubble. [explainxkcd](https://www.explainxkcd.com/wiki/index.php/2347:_Dependency)

And an interactive one: https://nesbitt.io/xkcd-2347/

## TL;DR?

This is not a normal software project. You won't find scripts to solve your problem. This project tries to 

- *explain* the vendor branch pattern
- *demonstrate* and *implement* vendor branches (have a look at the branches in the [sibling projects](FORKING.md))
- if you really want to see some code, search in the sibling projects

Don't know what vendor branching is? Read [this very short Wikipedia paragraph](https://en.wikipedia.org/wiki/Branching_\(version_control\)#Vendor_branching) that explains the concept.

Still here? Read another [Wikipedia paragraph](https://en.wikipedia.org/wiki/Software_rot#Forked_online_forum_example) to find out why it is an important pattern.

> The problem is comparable to people realizing they need tables to run their business. So they think ... *"Spreadsheets, that's what i need!"* And many years later some still don't understand they should have chosen the database path. The brave ones face the challenge to convert spreadsheets to databases. Many will never make the shift.

## Is vendor branching relevant for your project?

1. do you want to **copy** things ("stuff it somewhere") and there is no package manager to help you?
1. will the things you refer to in your code comments disappear in the future? *(actually, we all know most of the Internet is ephemeral, so even this question is not really relevant...)*

If you reply 'yes' to any of those questions, hop onboard.

## Big projects that use vendor branching

- **Android Open Source Project**: see [here](https://android.googlesource.com/platform/libcore/+/HEAD/tools/expected_upstream/README.md) for just one example. (`ojluni` means *"Open JDK Lang (`java.lang`) Util (`java.util`) Net (`java.net`) IO (`java.io`)"*, see also [here](https://news.ycombinator.com/item?id=10804656)). And see also [this](https://issuetracker.google.com/issues/37076169)...
- **FreeBSD** is probably the best example. [Here](https://cgit.freebsd.org/src/refs) is their vendor branch structure, just search for `vendor` on that page. [Here](https://docs.freebsd.org/en/books/developers-handbook/policies/#policies-contributed) and [here](https://docs.freebsd.org/en/articles/committers-guide/#vendor-import-git) they explain the vendor branch procedure. Notable vendors: **zlib**, **clang**, **gcc**, **libyaml**, ...
<!-- - **GCC**: evidence [here](https://gcc.gnu.org/gitwrite.html?#vendor) -->
- **MidnightBSD**: see [here](https://github-wiki-see.page/m/MidnightBSD/src/wiki/Git)
- send me more!

## Do your colleagues know the concept?

Please read [this page](TEST.md) to find out.

---

# Fork it [here](FORKING.md) and contribute with your preferred VCS!

*You may use vendor branching to do that :-J*

---

## The essential steps

1. Track external changes in vendor branches by successive imports and vendor tags
1. Do not modify anything in vendor branches
1. **Vendor branches are merged to main**
1. **... were changes can be applied if needed**
1. A *local* file tracks *metadata* about the vendor artefacts so that the vendor artefacts can always be found (until they vanish).
1. Feel for contributing to the vendor code? Branch off the vendor branch, send the patch and merge locally. (Remember that the next vendor drop might generate conflicts)
1. All this needs basic VCS mastery.

See the page [systems](systems/README.md) for the more detailed steps using various VCS.

## Introduction

You copied artefacts from a fancy place to your favourite VCS, tweaked it and now you discover that meanwhile the fancy place updated their code. What now?
Artefacts can be source code, data files, PDF files, supporting documentation...

This document is the zillionth attempt at explaining the vendor branching mechanism. Despite the Internet abound with how-to's, developers keep falling in the trap.

There is more: this is related to the concept of the [software supply chain](https://en.wikipedia.org/wiki/Software_supply_chain).

## The problem

*In short: copy-pasting artefacts ("stuffing in some subdirectory") is a seemingly easy way to get things imported in a project. but you will paye the price later:  the problem is the maintainance effort that will follow. Do not assume the stuff you copied is "written in stone" and will never change any more (be it inside your project or externally). Instead, every time you import anything from outside your project, be it code or data, do not bluntly copy-paste but try to apply vendor branching.*

Sometimes this problem is then solved by manual labor: porting external changes is a laborous approach prone to bugs. **Extremely instructive use cases are presented on [Wikipedia](https://en.wikipedia.org/wiki/Software_rot#Forked_online_forum_example)**.

Usually references of some form are added to the source code, e.g. ftp, snail mail, http, ... The problem is that these references might **disappear** at some point in the future. **This happens all the time with personal pages.** An example can be found in [this comment](https://github.com/Stellarium/stellarium/blob/dd006bc4095790dba6ceb7fe485284a6804a9fd4/plugins/Satellites/src/Satellites.cpp#L1929-L1931): **you will get a 404**: the pages are *gone*. *Those pages should somehow have been imported as vendor data.*

The approach looks daunting, but that is only appearance.

The external (source) version of such artefacts will often continue to evolve, but these modifications obviously will not be magically reflected in your project repository, thus *sometimes, if not often* leading to artifacts slowly getting totally outdated (hence the term "[code rot](https://en.wikipedia.org/wiki/Software_rot)").

## What can go wrong

- https://en.wikipedia.org/wiki/Supply_chain_attack
- https://nesbitt.io/2025/11/13/package-management-papers.html
- https://github.com/tudat-team/tudat-resources/issues/11
- the Kik case on npm ("left-pad incident") demonstrates what can go wrong when one doesn't vendor: 
	- https://en.wikipedia.org/wiki/Npm_left-pad_incident
	- https://www.theregister.com/2016/03/23/npm_left_pad_chaos/
	- https://qz.com/646467/how-one-programmer-broke-the-internet-by-deleting-a-tiny-piece-of-code
	- https://arstechnica.com/information-technology/2016/03/rage-quit-coder-unpublished-17-lines-of-javascript-and-broke-the-internet/
- or what happens when one trusts external vendors:
	- https://www.bleepingcomputer.com/news/security/dev-corrupts-npm-libs-colors-and-faker-breaking-thousands-of-apps

## Cases of special interest

First, there are cases that I'm personally interested in, and are discussed separately:

*Don't take it personally: the issue is widespread and totally forgiveable, as the pattern is seldom taken into consideration when a solution is needed for this typical problem.*

1. copy-paste issues in [Stellarium](cases/Stellarium/README.md) started the whole "vendor branching" project after [an interesting discussion](https://github.com/Stellarium/stellarium/discussions/1856)
1. the [SGP4 copy-pasting](cases/SGP4/README.md) is a specific example inside Stellarium but is actually a gigantic oil spill.
1. a [subdirectory of the C47 project](https://gitlab.com/rpncalculators/c43/-/tree/master/tools/rejig) drew my attention: it imports and then patches the vendor [rejig](https://tangentsoft.com/rejig/dir?ci=tip)

More examples can be found [here](EXAMPLES.md).

## A solution: [package managers](https://en.wikipedia.org/wiki/Package_manager)

Sometimes this can be solved by using package managers that automate the importing and updating of external "stuff" (typically code) and - important - allow to fine tune / pin which version is to be imported.

But package managers do not allow to modify the imported code out of the box *and* benefit from external updates. 

Also, package managers are not always the easiest way to deal with vendors, sometimes due to a lack of experience of contributing developers (that often are volunteers with diverse backgrounds and often come and go with drive-by contributions).

**Vendor branching is far easier to work with** than configuring package managers, as all the required knowledge resides in how to deal with branching. 

### Examples
<!-- more examples needed! -->

- C
	- CPM
- Python
	- `pip -e` is a great example of this. Modifying the vendor code [is less great](https://stackoverflow.com/questions/37668773/edit-package-installed-by-pip).
	- https://pip.pypa.io/en/stable/development/vendoring-policy/
	- https://pip.pypa.io/en/stable/cli/pip_wheel/
	- https://www.andrlik.org/dispatches/all-in-on-uv/ -> https://astral.sh/ -> https://docs.astral.sh/uv/
	- https://www.activestate.com/platform/supported-languages/python
- PHP
	- https://getcomposer.org/
- Java
	- http://maven.apache.org/
	- http://ant.apache.org/ivy/
	- http://www.jfrog.com/
	- ...
- .Net
	- http://nuget.codeplex.com/

And sometimes there will be no package manager provided with the artefact. Often, the artefacts will live in zip or PDF files or HTML pages...

### counter examples

Following could not be verified but might be similar to vendor branching (but far more complex):

- Quilt:
	- https://wiki.debian.org/UsingQuilt
	- https://www.debian.org/doc/manuals/maint-guide/modify

## Another solution: patches

The idea is not to import the vendor artefacts, but create (and store in the repo) patches that patch the vendor at compile/make/... whatever time.

An advanced solution might be [Not-forking](https://lumosql.org/src/not-forking/doc/trunk/README.md).

- https://shearer.org/articles/not-forking/
- https://codeberg.org/Not-forking/not-forking
- https://lumosql.org/src/not-forking/doc/trunk/README.md
- https://dl.acm.org/doi/10.1145/280277.280280
- complex!

## attempts to solve the issue

Source forges offer countless alternatives to manage vendor branching. This is maybe an indication that VCS should offer vendor branching as a built-in tool, as copying from outside sources (whether sibling, alien or other) is a common technique.

- https://gitslave.sourceforge.net/
- https://danielcestari.com/git-external/
- https://github.com/polka-dot-cat/clowder
- https://github.com/ingydotnet/git-subrepo
- https://github.com/jmnavarrol/python-multigit
- https://github.com/jmnavarrol/simplest-git-subrepos

See more solutions on the [examples](EXAMPLES.md) page.

## And now the KISS solution: **vendor branching**!

Prior notes

1. it is obvious that the problem is widespread, 
2. it is unlikely that the affected projects will change the chosen path *(don't fix what isn't broken?)*... 

So this whole discussion is mainly oriented to those who are still fresh in the discipline... And especially towards devs that are about to commit a "copy-paste offence".

**Vendor branching is far easier to work with** than working with package managers, as all the required knowledge resides in how to work with branching (and merging).

The concept already exists:

- in the venerable [CVS](https://www.gnu.org/software/trans-coord/manual/cvs/cvs.html), branch 1.1.1 is the branch that holds vendor code. The ["Cederqvist" PDF](https://www.gnu.org/software/trans-coord/manual/cvs/html_node/Tracking-sources.html) is delicious lecture.
- And [SVN](https://subversion.apache.org/blog/) 
	- (under ["Vendor Branches - Chapter 4. Branching and Merging"](https://svnbook.red-bean.com/en/1.8/svn.advanced.vendorbr.html)) is almost a reference.
	- see also https://svnbook.red-bean.com/nightly/en/svn.advanced.vendorbr.html
- [FreeBSD](https://github.com/freebsd/freebsd-doc/blob/main/documentation/content/en/articles/committers-guide/_index.adoc#54-vendor-imports-with-git) also explains the Vendor Branch concept (BTW - it uses `git subtree`).

Importing external artefacts requires a specific (and in this case a *simple* - believe me, it is not rocket science - as well as generic) and approach: the **Vendor Branch** approach. The proposed approach is KISS: *simple to apply to novice programmers*. By the way, the approach is valid in any VCS, such as SVN, Git, Mercurial, ClearCase, Fossil, TFS, CVS (where it already exists), you name it.

Importing external artefacts in vendor branches will also provide insight in what changed in those artefacts, just by inspecting the "diff" between successive vendor versions. Normally such changes should also be announced by the vendor.

Even if you think you will never change anything (which cannot be guaranteed), applying the vendor branching pattern will promote the practice.

This is in fact an important version control pattern and a recognised software-development practice.

## As a side note: the reverse situation: you are the vendor

Interestingly, one could also use the same concept when "subcontracting" your code as vendor code to an outside contractor company. 

1. You create a vendor branch from (a subset of) your own code and send that to the external party. That branch might sometimes need some tweaks so that you prevent things from reaching the external party. That branch serves as a reference.
1. When changes come back you merge those changes in that vendor branch (without changing them); maybe revert some things your removed  earlier in the branch; 
1. and finally merge to your own `main`.

Another example: external vendors that are embedded in a project

In https://gcc.gnu.org/git.html?#distrobranches, vendors are assigned a branch *they* use.

## Other options, to discuss

- clone the vendor into a *separate* repository
	- and import that as a submodule or vendor directory
	- inconvenience is that each developer has to do a clone or deal with submodules
- the monorepo approach
	- https://danluu.com/monorepo/
	- https://en.wikipedia.org/wiki/Monorepo

## See also

- The [NOTES](NOTES.md) page

### vendor branching concept

- https://portal.perforce.com/s/article/3374
- https://stackoverflow.com/questions/1710027/arguments-for-and-against-including-3rd-party-libraries-in-version-control/1710050

### Github

- new topic: https://github.com/topics/vendor-branching
- other topics that might or might not be related to Vendor Branching and might benefit from switching to the `vendor-branching` topic:
	- https://github.com/topics/vendor
	- https://github.com/topics/vendor-fork
	- https://github.com/topics/vendor-management
	- https://github.com/topics/vendoring
	- https://github.com/topics/vendors
- https://github.com/stars/axd1967/lists/vendor-branching

### Copy-pasta

- https://en.wikipedia.org/wiki/Software_rot
- https://en.wikipedia.org/wiki/Copypasta#Technology
- "*[copy-paste is evil](https://stackoverflow.com/questions/2490884/why-is-copy-and-paste-of-code-dangerous)*"
- https://www.cisa.gov/resources-tools/resources/product-security-bad-practices: _"Cache copies of all open-source dependencies within the manufacturer’s own build systems and do not update products or customer systems directly from unverified public sources."_ (Dead link, see instead https://github.com/cisagov/bad-practices/discussions/101)

## still TODO

- https://dep-team.pages.debian.net/deps/dep14/
- https://en.wikipedia.org/wiki/Upstream_(software_development)
- https://en.wikipedia.org/wiki/Dependency_hell
- https://reproducible-builds.org/docs/volatile-inputs/
- https://reproducible-builds.org/
- https://medium.com/@larsxschneider/talk-dont-fork-743a1253b8d

- could vendor branching be positioned as a relatively neglected form of software reuse and evolution management?

![image](images/xkcd/519px-disclaimer_2x.png)

> You say no human would reply to a forum thread about Tom Bombadil by writing and editing hundreds of words of text, complete with formatting, fancy punctuation, and two separate uses of the word 'delve'. Unfortunately for both of us, you are wrong. [explainxkcd](https://www.explainxkcd.com/wiki/index.php/3126:_Disclaimer)

