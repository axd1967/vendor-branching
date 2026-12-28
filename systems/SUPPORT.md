# Support by SCM

Could every SCM support vendor branching?

## occurrences

It looks like importing external content is far from exceptional, and many developers don't know the pattern. Much effort is spent time and again explaining the pattern.

See, for example,

- https://stackoverflow.com/questions/26217488/what-is-vendoring
- https://stackoverflow.com/questions/769786/vendor-branches-in-git/
- https://stackoverflow.com/questions/tagged/vendor-branch
- https://stackoverflow.com/questions/769786/vendor-branches-in-git
- https://groups.google.com/g/comp.software.config-mgmt/c/Rjd3WS7GJs8/m/khPfEU7XQyoJ
- https://groups.google.com/g/comp.software.config-mgmt/search?q=vendor%20branch

Also, it is not that trivial; it demands focus to run all the steps.
It should become explicit part of every VCS, even if several other VCS do mention it:

## CVS

- https://docs-archive.freebsd.org/44doc/psd/28.cvs/paper.pdf
- https://cvs.nongnu.org/

CVS had vendor branching as an explicit requirement in order to help Prisma track vendor drops.
The paper discusses the mechanism extensively.

- CVS is the only VCS I'm aware of that explicitly deals with vendor branching via the [import](https://www.gnu.org/software/trans-coord/manual/cvs/html_node/import.html#import) command. (See also [Tracking sources](https://www.gnu.org/software/trans-coord/manual/cvs/html_node/Tracking-sources.html#Tracking-sources)). But it is possible that CVS might not be able to handle file renamings?
- **it looks like CVS is the only VCS that has vendor branching "baked in". it looks like the concept has been overlooked by later VCS**
- CVS way
	- https://www.gnu.org/software/trans-coord/manual/cvs/html_node/What-is-CVS_003f.html
	- https://docs-archive.freebsd.org/44doc/psd/28.cvs/paper.pdf
	&opi=89978449&psig=AOvVaw3gqv8hL0XE5smH7Qtgqfrd&ust=1798567212485000

## embryonical support

### SVN
### Git
### Fossil

-------

- Git has Git-specific support:
	- submodules are designed to help in vendor management,
		- but this is restricted to Git vendor repos
		- nevertheless, this can be used to import alien vendor drops
		- submodules feel hairy to use; RTFM is essential...
		- submodules are hairy to use. for example, you can't use local submods, even for testing...
		- a quote from [git subtrac](https://github.com/apenwarr/git-subtrac) : *"git submodules have been very complicated and hard to use since the earliest days of git, and have not improved much. The complications stem from some major design issues..."*
	- in fact, I still can't find projects that are *happy* using submodules. Problems and limitations keep popping up.
	- the concept is mentioned in the [git-rm](https://git-scm.com/docs/git-rm#_using_git_add_a) command
	- [`git subtree`](https://github.com/git/git/blob/master/contrib/subtree/git-subtree.adoc) is a first attempt in that direction
	- last but not least, [`git subtree`](https://github.com/git/git/blob/master/contrib/subtree/git-subtree.adoc) is an evolution
- SVN has extensive docs on the pattern:
	- the original (v1.7) page (see ["Vendor Branches - Chapter 4. Branching and Merging"](https://svnbook.red-bean.com/en/1.7/svn.advanced.vendorbr.html)) is almost a reference.
	- the [version 1.8 page](https://svnbook.red-bean.com/en/1.8/svn.advanced.vendorbr.html#svn.advanced.vendorbr.foreign-repos) (DRAFT as of 2026-11-29)
	- quote: *"Unfortunately, there is no single best way to manage vendor branches in Subversion."* It looks like this is a fundamental issue for all VCS.
	- according to [this nightly SVN book page](https://svnbook.red-bean.com/nightly/en/svn.advanced.vendorbr.html) [svn copy](https://svnbook.red-bean.com/nightly/en/svn.ref.svn.c.copy.html) seems to offer support
	- and [this post](https://subversion.apache.org/blog/2013-06-28-foreign-repository-copies.html)
	- there might be issues with remote svn props
	- https://svnbook.red-bean.com/nightly/en/svn.advanced.externals.html: externals are only for "read-only" vendoring.
	- TortoiseSVN might not be able to do svn foreign copy
	- https://blog.bigsmoke.us/2009/07/20/svn-vendor-branches
- Fossil mentions it vaguely in the [addremove command](https://fossil-scm.org/home/help/addremove)
	- Fossil itselve has to deal with the [issue](https://fossil-scm.org/forum/forumpost/bcb05fd5f6d471c4), as it depends on [SQLite](https://sqlite.org/src/dir) (which is also [part](https://fossil-scm.org/home/finfo?name=extsrc/sqlite3.c) of Fossil's sourcecode)
	- SQLite is also copy-pasted ("mirrored", but not identical) to https://github.com/sqlite/sqlite
	- see also 
		- https://fossil-scm.org/forum/forumpost/82b4e73732
		- https://fossil-scm.org/forum/forumpost/ea0647806364f000 (although this deals with "read-only" artefacts)
		- https://fossil-scm.org/forum/forumpost/0ef46fe198e15485
- Mercurial might have support for it:
	- https://wiki.mercurial-scm.org/subrepos
	- https://wiki.mercurial-scm.org/ForestExtension
	- https://mercurial.aragost.com/kick-start/en/subrepositories/
	- a Hg [post](https://lists.mercurial-scm.org/pipermail/mercurial/2012-August/096977.html)?
- a [post](https://acme.bradapp.net/clearcase/) related to ClearCase. Search for "Vendor".

A VCS should provide support to import

- from sibling repositories
- "alien" repository artefacts (entire directories as well as single files)

This is not the same as the initial import/conversion procedures that various VCS offer.

Alternatively, VCS user guides should dedicate a chaper at workflows, including ways to import artefacts from external sources.

