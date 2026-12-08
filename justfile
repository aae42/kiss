# this list
default:
  just --list --unsorted

# preview test site
preview:
  hugo serve --source exampleSite --themesDir ../.. --theme kiss

# list release tags, newest first
releases:
  git tag --sort=-v:refname

# tag a release and push it (e.g. just release v0.3.0 "add dark mode")
release VERSION MESSAGE:
  git tag -a {{VERSION}} -m "{{MESSAGE}}"
  git push origin {{VERSION}}
