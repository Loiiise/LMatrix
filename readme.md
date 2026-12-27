# LMatrix
This is a hobby project. I will get to writing a proper readme when the project is at a reasonable stage and its logic isn't changing all the time anymore.
Until that point this readme is just a note to self on what I'm doing :)

# Pipelines
## Build and test
Does what it says. If it doesn't pass, merge is blocked. Simple as that.

## Version check
Checks version in feature branch and compares it to main. If it's the same but the code changed, it fails. Might not be blocking for the merge, but does warn the user just for an easy check.

## Release
Upon changes in main, checks if version is changed. If so, it releases the new version in GitHub.

# Developer notes
Use `cabal haddock` to generate documentation.

Also if something funky is up while running the usual `cabal test --test-show-details=direct`, please please please run `cabal clean` before you break your head over it.

`cabal repl` lets me run the lib in the commandline.