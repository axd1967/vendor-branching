# Support by SCM: the "VB gap"

This page **(WIP)** explores the idea of incorporating VB support in all VCS.

## Vendor branching is a recurring need

Here are several examples where s a blunt copy-pasta is tempting because of the small size/amount of vendor artefacts: 

- https://github.com/r-lyeh/single_file_libs. This project lists hundreds of "single-file" projects that are most easily copy-pasted.
- https://github.com/nalgeon/zero
- ...

It is my belief that importing external content is far from exceptional, and many developers don't know the pattern. Much effort is spent trying to explain the pattern over and over again; many projects exist that try to bridge the **VB gap**.

See, for example,

- https://stackoverflow.com/questions/26217488/what-is-vendoring
- https://stackoverflow.com/questions/769786/vendor-branches-in-git/
- https://stackoverflow.com/questions/tagged/vendor-branch
- https://stackoverflow.com/questions/769786/vendor-branches-in-git
- https://stackoverflow.com/questions/4500305/git-repository-within-git-repository
- https://groups.google.com/g/comp.software.config-mgmt/c/Rjd3WS7GJs8/m/khPfEU7XQyoJ
- https://groups.google.com/g/comp.software.config-mgmt/search?q=vendor%20branch

Manually running vendor branching is not trivial; it demands focus to run all the steps.

## evolution of VB support

### 1. CVS

Prisme developed CVS with vendor branching as an explicit requirement. This quite interesting [paper](https://docs-archive.freebsd.org/44doc/psd/28.cvs/paper.pdf) discusses the use case extensively.
> This tool also addresses the increasing need for tracking third-party vendor source distributions while trying to maintain local modifications to earlier releases.

CVS even touches the concept of "dual derivations of files", "dual-derived files": having to deal with two vebdors (SunOS and BSD).

CVS is the only VCS I'm aware of that explicitly deals with vendor branching (via its [import](https://www.gnu.org/software/trans-coord/manual/cvs/html_node/import.html#import) command). 

This might be good starting point to investigate how to reintroduce the feature. The vendor templates are also good material.

More links

- https://www.gnu.org/software/trans-coord/manual/cvs/html_node/What-is-CVS_003f.html
- https://cvs.nongnu.org/
- https://www.gnu.org/software/trans-coord/manual/cvs/html_node/Tracking-sources.html#Tracking-sources

### 2. SVN

SVN does not include support, but has been promoting the pattern. This is probably the next best option to baking support in VCS.

- the original (v1.7) page (see ["Vendor Branches - Chapter 4. Branching and Merging"](https://svnbook.red-bean.com/en/1.7/svn.advanced.vendorbr.html)) is almost a reference. (I discovered VB via that page somewhere in 2013.)
- the [version 1.8 page](https://svnbook.red-bean.com/en/1.8/svn.advanced.vendorbr.html#svn.advanced.vendorbr.foreign-repos) (DRAFT as of 2026-11-29)
- an interesting quote: *"Unfortunately, there is no single best way to manage vendor branches in Subversion."*. Could this be a fundamental issue for all VCS?
- there might be issues with **remote svn props**
	- https://svnbook.red-bean.com/nightly/en/svn.advanced.externals.html: externals are only for "read-only" vendoring.
- TortoiseSVN might not be able to do svn foreign copy

More links

- according to [this nightly SVN book page](https://svnbook.red-bean.com/nightly/en/svn.advanced.vendorbr.html) [svn copy](https://svnbook.red-bean.com/nightly/en/svn.ref.svn.c.copy.html) seems to offer support
- and [this post](https://subversion.apache.org/blog/2013-06-28-foreign-repository-copies.html)
- https://blog.bigsmoke.us/2009/07/20/svn-vendor-branches proposes yet another script to handle VB

### 3. Git

Git has Git-specific support:

- the word "vendor" is mentioned in the [git-rm](https://git-scm.com/docs/git-rm#_using_git_add_a) command
- submodules are designed to help in vendor management,
	- but are restricted to "sibling" Git vendor repos
	- submodules are hairy to use. RTFM is essential... for example, you can't use local submods, even for testing...
	- a quote from [git subtrac](https://github.com/apenwarr/git-subtrac) : *"git submodules have been very complicated and hard to use since the earliest days of git, and have not improved much. The complications stem from some major design issues..."*. I think this is yet another indication of the need.
- in fact, I'm nt sure I can find projects that are *entirely happy* to use submodules. *(Let me know?)* Problems and limitations keep popping up.
- [`git subtree`](https://github.com/git/git/blob/master/contrib/subtree/git-subtree.adoc)
	- is an improvement, but restricted to Git vendors
	- I suspect that this is the closest to a full vendor branch import feature

### 4. Fossil
Fossil mentions it vaguely in the [addremove command](https://fossil-scm.org/home/help/addremove)

Fossil cannot create orphan branches; a workaround is to branch off the root commit of a project ([post](https://fossil-scm.org/forum/forumpost/d212a44dd7))

```
fossil open ../project.fossil HASH-OF-INITIAL-EMPTY-CHECKIN
```

- Fossil itselve has to deal with [VB](https://fossil-scm.org/forum/forumpost/bcb05fd5f6d471c4), as it depends on [SQLite](https://sqlite.org/src/dir) (which is also [part](https://fossil-scm.org/home/finfo?name=extsrc/sqlite3.c) of Fossil's sourcecode). I dn't know (yet) how exactly both are playing together; the advantage is that both are maintained by the same team.
- SQLite is also copy-pasted ("mirrored", but not identical) to https://github.com/sqlite/sqlite . VB might help.
- [Child projects](https://fossil-scm.org/home/doc/trunk/www/childprojects.wiki) could be related to a limited form of vendor branching.

More links

- [possibility of creating an empty branch](https://fossil-scm.org/forum/forumpost/1ac1eb001010ea68)
- https://fossil-scm.org/forum/forumpost/82b4e73732
- [3rd party code?](https://fossil-scm.org/forum/forumpost/ea0647806364f000) (although this deals with "read-only" artefacts)
- [best way to branch and merge from git into fossil?](https://fossil-scm.org/forum/forumpost/0ef46fe198e15485)

### 5. Other VCS

- Mercurial might have sibling support for it:
	- https://wiki.mercurial-scm.org/subrepos
	- https://wiki.mercurial-scm.org/ForestExtension
	- https://mercurial.aragost.com/kick-start/en/subrepositories/
	- a Hg [post](https://lists.mercurial-scm.org/pipermail/mercurial/2012-August/096977.html)?
- search for "Vendor" in [this post](https://acme.bradapp.net/clearcase/) related to ClearCase. Search for "Vendor".

### 6. and beyond

Many libraries have been written to bridge the VB gap. Source forges offer countless alternatives to manage vendor branching. This is an indication that VCS should offer vendor branching as a built-in tool, as copying from outside sources (whether sibling, alien or other) is a common technique.
And much effort is still being spent in forums, trying to explain the concept.

## Support by any VCS

A VCS should provide support to import

- from sibling repositories
- "alien" repository artefacts (entire directories as well as single files)

This is not the same as the initial import/conversion procedures that various VCS offer.

Note that remote branches are in fact vendor branches.

## A proposed workflow

WIP

Strictly speaking, every VCS already has the tools to support vendor branching, as it is no more than tracking vendor code in a separate, pristine branch that is kept up-to-date wth vendor releases.

The CVS approach to start off a clone of the vendor (using the vendor's VCS), then import from there.

The import could then detect whether this is 

- a sibling (and thus re-use SHA information such as done by `git subtree`)
- an alien import
- other (an exploded tarball)

## Workaround/alternative

Following the SVN example, VCS user manuals/guides should **at least** dedicate a section on the ways to import artefacts from external sources. This must include how to create and use the vendor file.

## Questions

- have CVS users never missed the `cvs import` command in later VCS?
- have VCS developers considered `import`?
- are orphan branches fundamental to vendor branch creation?
- should import scripts use vendor branches?
- should import scripts be able to import at any point in a project lifecyle, rather than only at startup?
- could vendor branching be positioned as a relatively neglected form of software reuse and evolution management?

## Still to do

- CVS design/implementation
- how to deal with
	- sibling vendors
	- alien vendors
	- other types of artefacts
- study how different scripts try to bride the VB gap, whay and how they try to solve:
	- how `git subtree` works
		- changes 2.25.1..2.98
		- https://apenwarr.ca/log/20090430-a-new-alternative-to-git-submodules-git-subtree
		- https://github.com/git/git/blob/master/contrib/subtree/git-subtree.adoc
		- https://david.rothlis.net/vendor-branch/
		- https://www.atlassian.com/git/tutorials/git-subtree
	- https://github.com/jmnavarrol/simplest-git-subrepos
	- https://github.com/jmnavarrol/python-multigit
	- https://github.com/thejoshwolfe/git-vendor
		- a script to automate vendor branching
		- an interesting and extensive discussion of alternatives: makes a comparison with
			- submodules,
			- subtree,
			- [brettlangdon's git-vendor](https://github.com/brettlangdon/git-vendor) (dead?)
		- can the `subdir` option deal with large vendors?
		- maybe too complicated?
		- **but... it looks orphaned. a typical (and ironic) issue**
	- many more
		- https://github.com/cristibalan/braid
		- https://github.com/tim-janik/git-vendor-replay
		- https://github.com/carvel-dev/vendir
		- https://github.com/kovetskiy/manul
	- https://gitslave.sourceforge.net/
	- https://danielcestari.com/git-external/
	- https://github.com/polka-dot-cat/clowder
	- https://github.com/ingydotnet/git-subrepo
	- An advanced solution might be [Not-forking](https://lumosql.org/src/not-forking/doc/trunk/README.md).
		- https://shearer.org/articles/not-forking/
		- https://codeberg.org/Not-forking/not-forking
		- https://lumosql.org/src/not-forking/doc/trunk/README.md
		- https://dl.acm.org/doi/10.1145/280277.280280
		- complex!
	- unclear what to do with it: Quilt
		- https://wiki.debian.org/UsingQuilt
		- https://wiki.debian.org/Projects/DebSrc3.0
		- https://raphaelhertzog.com/2010/11/18/4-tips-to-maintain-a-3-0-quilt-debian-source-package-in-a-vcs/
		- https://raphaelhertzog.com/2012/08/08/how-to-use-quilt-to-manage-patches-in-debian-packages/
		- https://www.debian.org/doc/manuals/maint-guide/modify
		- https://perl-team.pages.debian.net/howto/quilt.html
