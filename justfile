# this list
default:
  just --list --unsorted

# preview test site
preview:
  hugo serve --source exampleSite --themesDir ../.. --theme kiss
