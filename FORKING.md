# Forking

You know what forking means. So why a separate page for this?

Because my own "forks" apply the vendor branching pattern.

These are the current forks:

## 1. [GitHub](https://github.com/axd1967/vendor-branching) 

- this repo acts as a **vendor** for the others
- the others below are not so fast to keep the pace, so expect them to be lagging ;-)

## 2. [GitLab](https://gitlab.com/axd/vendor-branching) 

- **this is not a clone**
- it imports the GitHub version as a vendor branch (using `git subtree`)...
- ... and modifies it locally. (compare [this](../README.md) to [that](https://gitlab.com/axd/vendor-branching/-/blob/master/vendor/vendor-branching/README.md).)

## 3. [ChiselApp](https://chiselapp.com/user/axd/repository/vendor-branching) 

- treats the GitHub version as an "alien VCS"
- and therefore imports it **as a zipfile**
- and also adds some modifications
- unfortunately, I'm still struggling with Fossil, so not much will change there

What's up next? 

- Make the circle complete by modifying things in repos 2 and 3, and contribute those modifications back to repo 1.

