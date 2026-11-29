# AI agents and vendor branching

![image](../../images/xkcd/modern_tools_2x.png)
> [explainxkcd](https://www.explainxkcd.com/wiki/index.php/2510:_Modern_Tools) (more on AI [here](https://www.explainxkcd.com/wiki/index.php/Category:Artificial_Intelligence))

This page is WIP as this is WISE (What I Started Exploring).

With the advent of AI, the copy-paste movement has expanded to a next level: copy-pasting via cloning.

**AI agents need to be taught too the vendor branching pattern.**

Otherwise the same problem will propagate even more exponentially because forking wil become much more easy, disregarding the fundamental issue: how to deal with the updstream changes. 
The approaches I often see is to generate patch files that tweak the vendor artefacts. But this amounts to leaving out the vendor branch. What then when upstream changes? Same problem.

Here are unpolished templates:

- [AGENTS](AGENTS.md)
- [VENDOR](VENDOR.md) (could also be part of AGENTS.md?)

These files would also be nested in vendor directories?

A second iteration... including package managers when possible

- [AGENTS-2](AGENTS-2.md)
- [VENDOR-2](VENDOR-2.md)

This is probably only part of the agentic work. I'm still learning.

----

Notes to self: (this list is expanding rapidly)

- https://emergent.sh/news/claude-code-skips-agents-md-1-6-repos-study
- https://forum.swissmicros.com/viewtopic.php?f=41&t=4936
- https://forum.swissmicros.com/viewtopic.php?f=46&t=4876

TODO

- https://conventionalbranch.org/
- https://www.conventionalcommits.org/
- https://agents.md/ / https://github.com/agentsmd/agents.md
- https://r2.damoang.net/data/editor/2606/4b9bb99.pdf
- https://www.reddit.com/answers/761b2458-416d-4446-8d5f-1beeee27d405/?q=How+AI+coding+agents+explain+code+changes&source=PDP&ep=pdp_unit&relatedPostId=t3_1nfzhqd&tl=en
- https://www.reddit.com/r/github/comments/1xto5ge/has_ai_changed_the_way_people_contribute_to/
- https://youtu.be/cxwfrohYCcc?is=I2UPk8NaiGZTFrzE
- https://en.wikipedia.org/wiki/Vibe_coding
- https://en.wikipedia.org/wiki/List_of_AI-assisted_software_development_tools
- https://en.wikipedia.org/wiki/Natural_language_programming
- https://steve-yegge.medium.com/welcome-to-gas-town-4f25ee16dd04
- https://stackoverflow.com/ai-assist/shared/4adf31b5-4c07-4b3b-9fc1-61d89536a4b7
	- impact on diff

