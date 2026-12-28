# Advice for vendors

Vendors often have no idea how to publish artefacts so that they can easily be vendor dropped.

## 1. Artefacts should be exposed as

- repositories (any VCS should be fine)
- text files (example: https://ssd.jpl.nasa.gov/ftp/eph/planets/other_readers.txt)

## 2. Avoid if possible

- PDF containing source code; prefer LaTeX
- HTML pages
- tarballs
- copies of similar artefacts across various media (a combination of web pages, tarballs, repositories, ...) as this adds to the confusion where the latest version of the artfacts actually reside. This creates yet another layer of copy-pasta...

## 3. Promote vendor branch, combat pure copy-pasting

- promote the Vendor Branch approach rather than just let other projects copy your stuff
- You can't prevent copy-pasting, but it will help THEM as well as YOU
- It's a win-win situation

Maybe add it to your `CONTRIBUTING` or `COPYING` page?

