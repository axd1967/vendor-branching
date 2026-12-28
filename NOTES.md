# Notes

## Advice for vendors

Vendors often have no idea how to publish artefacts so that they can easily be vendor dropped.

### 1. Artefacts should be exposed as

- repositories (any VCS should be fine)
- text files (example: https://ssd.jpl.nasa.gov/ftp/eph/planets/other_readers.txt)

### 2. Avoid if possible

- PDF containing source code; prefer LaTeX
- HTML pages
- tarballs
- copies of similar artefacts across various media (a combination of web pages, tarballs, repositories, ...) as this adds to the confusion where the latest version of the artfacts actually reside. This creates yet another layer of copy-pasta...

### 3. Promote vendor branch, combat pure copy-pasting

- promote the Vendor Branch approach rather than just let other projects copy your stuff
- You can't prevent copy-pasting, but it will help THEM as well as YOU
- It's a win-win situation

Maybe add it to your CONTRIBUTING page?

## Notes for vendor dropping

These notes apply to all VCS, even if Git is used frequently. (FIXME)

## fundamental VCS issue?

I'm beginning to suspect that this is a fundamental pattern that is not known enough by most developers.

See, for example,

- https://stackoverflow.com/questions/26217488/what-is-vendoring
- https://stackoverflow.com/questions/769786/vendor-branches-in-git/
- https://stackoverflow.com/questions/tagged/vendor-branch
- https://stackoverflow.com/questions/769786/vendor-branches-in-git

Also, it is not that trivial; it demands focus to run all the steps.
It should become explicit part of every VCS, even if several other VCS do mention it:

- CVS is the only VCS I'm aware of that explicitly deals with vendor branching via the [import](https://www.gnu.org/software/trans-coord/manual/cvs/html_node/import.html#import) command. (See also [Tracking sources](https://www.gnu.org/software/trans-coord/manual/cvs/html_node/Tracking-sources.html#Tracking-sources)). But it is possible that CVS might not be able to handle file renamings?
- **it looks like CVS is the only VCS that has vendor branching "baked in". it looks like the concept has been overlooked by later VCS**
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

## vendor tag naming

When working with vendor branches, you will need to choose a tag to define the vendor versions.

1. If the vendor provides a clean tag such as `v1.0`, start off it
1. Sometimes the vendor never creates tags. In that case, start with a variant of an ISO date of today's date (or a vendor date if it is provided somewhere), e.g YYYY-MM-DD_HH-MM
1. to avoid tag name clashes, choose a format that organises tags and avoids clashes, such as `vendor/[<vendor name>/]<vendor project name>/<vendor tag>`.

If the remote imports your project with `git subtree --no-squash`, you can add that project as a remote that will fuse with your tree. I didn't go deeper, but it might become confusing when you start pushing their tags and branches to your public repo. But it is possible.
An issue that will then appear is that git tags will get mixed.
Therefore, I recommend to prefix (group) your own tags with e.g. your *product name*:

```
git tag <your project>/v/<SEMVER...> <branch>
```

This will separate your tags from imported tags. In fact you should always use a separate group for your project tags, in case someone else imports your tags.

In at least one VCS client (Sourcetree), the slashes are use to build a nice tree.
Also, I'm not sure future implementations of Git will off that same nice tree that you can find under `.git/refs/heads, .git/refs/remotes, ...` (look in `.git/packed-refs` for the tag hierarchy).

## vendor branch naming

Suggested vendor branch naming: 

`vendor/[<vendor name>/]<vendor project>/source`

The "`vendor/`" prefixes are meant to draw the attention to the use of vendor branching and will also help in organise and deconflict refnames.
The `/source` suffix allows to also add conttributions branches (see next paragraph).

If there are chances that your branches end up in other repos, consider prefixing with your project name (see tags above).

A similar approach *could* be used for the vendor directory, but is not essential.

As similar naming schema is recommended when you import several remotes.

## vendor contributions

Suggested vendor contribution branch naming: 

`vendor/[<vendor name>/]<vendor project>/contrib/<contribution name>`

## about the VENDOR file

- The VENDOR file should also list the history of vendor drops because VCS history might not be available (eg when publishing as tarfile).
- Add and commit a ``VENDOR.md`` file to the merged vendor directory (NOT the original vendor directory) that contains relevant **metadata**
	- consider including the keyword "VENDOR" somewhere so that it can also be grepped if needed
	- add instructions to help finding back the source
	- Make sure to include any PDF or comparable document that documents the vendor artefact but was not included by the vendor, as well as where that PDF, data file, ... can be found
- provide example CLI commands (**especially when using `git subtree`!**) that can easily be pasted in a terminal to update the vendor.
- **in fact, consider turning the VENDOR file into a script so that users can run vendor drops rather than having to type in commands**
- sometimes the script will be too difficult to write. Start with simple instructions.
- if possible, include checksum GPG key fingerprint
- this file also plays an important role for AI agents. At the time of writing was not aware of the filename convention
- it is possible that this file will have to describe local modifications in order to help with merge conflicts
- the vendor file could include [SBOM](https://en.wikipedia.org/wiki/Software_supply_chain#Software_Bill_of_Materials) information:
	- name and version
	- supplier info
	- **LICENSE** confirmation
	- its dependencies
	- known issues

## Binary data files

Some artefacts are not available as text but in binary formats. Examples:

- [Yale Bright Star Catalog](http://tdc-www.harvard.edu/catalogs/catalogsb.html)
- `iras.tar.gz` at http://tdc-www.harvard.edu/catalogs/iras.html

Remember to also include the documentation:

- http://tdc-www.harvard.edu/catalogs/iras.header.html
- http://tdc-www.harvard.edu/catalogs/iras.entry.html

*This needs to be further worked out: how to ingest HTML? As txt? Full HTML can often be ok? html2text?*

Other example: XML schema
Sometimes a format is accompanied by a metadata section describing the format of the data. This metadata is an important artefact to commit to an vendor branch. *Changes to the schema will be readily identified as diffs in the vendor branch. That's why such files must be ingested too.*

Sometimes, conversion routines need to be written or updated so that external data fits the project; maybe the data oitself is not needed, but only the generated data? These routines do not belong in the vendor branch, but in your project. 

## participating in the vendor project

1. never modify the vendor branch
1. contribution branch always branches off a vendor tag!
1. you will have to merge main to contribution branch in order to run tests
1. send a patch to the vendor. remember to specify the vendor tag otherwise the vendor might not be able to handle your patch.
1. merge the contribution branch to main

## Patching

In some circumstances you want to also contribute to the vendor's project.

If the vendor uses a Git repo that you can access, create a pull request and skip the remainder of this section on patching.

Otherwise you need to send a patch, because your vendor directory contains totally different SHA-1 commits (that you created during the vendor drop), so the vendor's Git won't know how to apply your PR/patch.

There are a few ways to handle this situation.

### Create a patch file (e.g. with `git diff`)

If your changes don't contain binary files, run a diff and send that to the vendor.
Remember to generate a diff relative to the vendor directory.

```
git diff --relative=<vendor path>  <branch base>..<branch head>
```

It might be good to review the generated text file, you never know... For example, to detect if the patch did touch binary files.

The vendor will apply your patch (probably via a branch) using the classical `patch` program

```
patch -p1 < patchfile
```

Sometimes `git bundle` can be helpful.

### How to include binaries with patches

If your patch adds/changes binary files, then supply those separately.

TO CONFIRM: edit the patch file, remove the references to binaries(?), and mention this to the vendor.

### Creating a patch (e.g. using `git archive`)

The easiest way (also to avoid the binaries issue) is to send an entire archive *of the vendor directory* of your branch.
The vendor will then ingest that in a branch (actually they are doing a kind of vendor drop...) and run their diff/merge/etc.

```
git archive --format=tgz --output=<tarfile>.tgz <head>:<path to vendor directory> [path]
```
This creates a tgz file (run `git archive --list` for the formats) of the commit `<head>` relative to the vendor directory dirname.

Note that this even works for a single vendor file, should you have chosen not to use a directory for the vendor artefact.

### bundle the vendor

Sometimes, it might be preferrable to convert a Git repo to a `git archive` in order to perform the vendor drop.
This can be used to perform a subsequent vendor drop in an alien VCS.

## Artefacts embedded in PDF, HTML, ...

Sometimes, artefacts are not available as ready to ingest source code. E.g. a paper can explain an algorithm, contain (symbolic) code, etc.

Such artefacts cannot magically be turned into source code.

The idea is to store the *original* artefact (PDF, binary file, ...) in a separate folder (eg 'raw/') in the vendor directory, then painfully (yes...) extract the code into another separate folder. (And/or maybe ask the author to provide a git repo, a file, archive, ...)

If there is no tarball to explode, do not empty the vendor directory, but *manually* update what changed. Often this can be accomplished via scripts. (??)

And then only merge to main/master/... where you applied *your* changes.

Example with two vendors:

- rejig can be imported "as is"
- the TK paper was published as a PDF

```
.
├── src/
└── vendors/
    ├── .../
    ├── rejig/
    │   ├── rejig/
    │   └── VENDOR.txt
    └── TK-paper/
        ├── original/
        │   └── paper.pdf
        ├── rewritten/
        │   └── paper.txt
        └── VENDOR.txt
```

## Importing vendor code written in other languages

If the artefact is not usable without extensive rewriting (e.g. Fortran code in a C++ project), it might still make sense to vendor the original file; it will serve as an excellent reference.

This also applies for cases where explanatory/example (pseudo) sourcecode is offered; this code is essential documentation that the vendor might update occasionally.

In such a case, there is no need to rewrite the artefacts (see previous item).

## Version information in vendor file/directory paths

Sometimes, packages deflate to directories/files with path names containing version information. An example is the FAQ file of [this landscape](http://www.alienbasecamp.com/Stellarium/sun.htm).

This is a bad practice, sometimes done by developers that do not have access to a good VCS. (Note also the CR/LF issue in that example.)

In such cases, the version information should be removed before committing the vendor drop so that the history of changes can be tracked.
This is a delicate step, as the "pristine copy" requirement is no longer fulfilled. If filename information is part of the correct functioning of the imported artefacts (e.g. it is also referenced in vendor scripts, in linked data, etc), then you are facing a difficult problem. In such a case (for now), it might be better to not rename the vendor file paths at all and accept that file history must be discovered by other means (e.g. a manual diff). *TODO find a better way here.* Note that Git might be able to find out what changed in renamed files.

## Dealing with coding style/conventions

When modifying vendor code, stick to the vendor coding style/conventions. Rewriting for readbility etc. will likely lead to massive conflicts at the next vendor drop.

## converting existing copy-pasta to vendor branch

This is still experimental, as the conversion is not trivial.

Steps that are likely to be followed:

1. locate the external vendor
1. identify the vendor artefacts in the project
1. create the vendor structure (branch, directory)
1. reapply the local changes

## To be evaluated:

- relationship with **Dependabot**
- an [interesting question](https://stackoverflow.com/questions/25375400/svn-vendor-branch-with-out-of-order-releases) ('ve created [this issue](https://github.com/axd1967/vendor-branching/issues/7)) to deal with: how to deal with major/minor vendor or maintenance releases (eg the chronological sequence is v1 - v2 - v3 - and then v1.1 - v4 - v2.1 - ...). 
	- v1.1 should fork off v1 
	- v2.1 off v2
	- but how to integrate these into `master`?
- another issue: what if the vendor also uses vendoring (and especially: also publishes the vendor material)? Answer [here](https://github.com/axd1967/vendor-branching/issues/10)...

- [git subtree merging](https://git-scm.com/book/en/v2/Git-Tools-Advanced-Merging.html#_subtree_merge) (which is not the same as the `git subtree` command), applies to vendors using Git only ("sibling vendors").
- how to convert existing (modified or not) code to a vendor branch`
- a [rebasing vendor branch workflow](https://talesfromthearmchair.net/a-rebasing-vendor-branch-workflow-for.html)
	- if you read this far, we need to grok that
	- because rebasing might give issues.
- how to deal with huge repos, (think also of extensive refactoring...) 
	- an interesting approach is to make a mirror of the vendor, apply local changes, and import the branch with the modified files "somehow" (not sure [CPM](https://github.com/cpm-cmake/CPM.cmake/discussions/720) is needed) in the local project.
	- such as the migration of TLE format to spacedatastandards OMM (see [SGP4](cases/SGP4/README.md): their repo is too big for the average developer to ingest *as a vendor branch*.
	- what about vendor projects that are very active
	- sometimes, the vendor drop needs to be trimmed
- remember to check whether the license may or may not allow vendor branching

- https://github.com/jmnavarrol/simplest-git-subrepos

