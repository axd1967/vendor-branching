# Examples

(Projects that came on the radar, in the reverse order in which we became aware of them)

Feel free to suggest more examples. I'm especially looking for GOOD examples.

## good

Projects that use the Vendor Branching approach.

- AOSP: [here](https://android.googlesource.com/platform/libcore/+/HEAD/tools/expected_upstream/README.md) explains how to update `libcore` from OpenJDK. `ojluni` is "OpenJDK + libcore". VB is used to incorporate Java class-library implementations originating from OpenJDK, while adapting them where necessary for Android.
- FreeBSD. Evidence [here](https://docs.freebsd.org/en/articles/committers-guide/#vendor-import-git); the vendor branches and tags can be found [here](https://cgit.freebsd.org/src/refs/). Note that they use `git subtree` and a 2-step approach: each vendor is vendored in their own repo, and those repos are then vendored in the main project. This is probably the approach to implement a generic VCS tool: just as CVS did, use some local directory that can be used to import a vendor, or run a vendor drop from.
<!-- - GCC: [here](https://gcc.gnu.org/gitwrite.html?#vendor); see scripts [git-add-vendor-branch.sh](https://github.com/gcc-mirror/gcc/blob/master/contrib/git-add-vendor-branch.sh) and [git-fetch-vendor.sh](https://github.com/gcc-mirror/gcc/blob/master/contrib/git-fetch-vendor.sh) -->
- MidnightBSD: see [here](https://github-wiki-see.page/m/MidnightBSD/src/wiki/Git)
- https://gitlab.com/axd/vendor-branching ;-J

## "tooled"

Projects that identified the vendor branch issue and chose to delegate vendoring to tools *(other than package managers)*.

- Projects using https://github.com/thejoshwolfe/git-vendor

## "copy-pasta under the hood"

These still copy-paste or clone etc but the artefacts are not stored in the repo.

## problematic?

Vendor projects where downstream users should most probably use vendor branching rather than simply copy-pasting:

- https://github.com/r-lyeh/single_file_libs
- https://github.com/nalgeon/zero

## bad/copy-pasta

Note that these and following examples are likely "lost causes"... Because it is not easy to change a project once a direction has been chosen.

- not formally bad, but likely to invigte blunt copy-pasta: https://github.com/r-lyeh/single_file_libs
- [DGS](https://www.dragongoserver.net/forum/read.php?forum=10&thread=53713): 
	- https://sourceforge.net/p/dragongoserver/dgs-main/ci/master/tree/js/ is the first obvious candidate for copy-pasta:
		- https://sourceforge.net/p/dragongoserver/dgs-main/ci/master/tree/js/lang-ext.js refers to https://github.com/jkk/eidogo/blob/master/player/js/lang.js
	- https://sourceforge.net/p/dragongoserver/dgs-main/ci/master/tree/js/jslint-dgs.conf
		- http://www.JavaScriptLint.com (502...)
	- JQuery seems to be a much-copy-pasta'ed library... According to Google, JQuery is no longer needed as modern web browsers and native JavaScript have adopted almost all the features jQuery was originally created to provide.
	- I'm stopping here because several other files already refer to other vendors...
	- several http links are dead; this is another issue: outdated links. a bot should regularly check for dead links and trigger a manual process to update these (maybe try to find the source), or declare them formally dead. Note to self: maybe check how Wikipedia deals with dead links?
- Neobot contains copy-pasta:
	- https://github.com/Neobot/PC/tree/master/External
	- https://github.com/Neobot/PC/tree/master/External/QCustomPlot
	- https://github.com/Neobot/PC/tree/master/Qt
- see also the [special cases](cases/README.md)
	- https://github.com/Stellarium/stellarium/discussions/1856
- [extsrc/](https://fossil-scm.org/home/dir?ci=trunk&name=extsrc)

## ugly

The worst category. To be defined... 

- Maybe projects that copy-paste without even mentioning the source? That use sources with unknown provenance?

