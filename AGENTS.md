# AGENTS.md

this project uses `devbox`.
you can see what tools are available to you by looking at `devbox.json`.
to run a tool via devbox you can run `devbox run -- <the command>`.

to add new tools you can suggest adding them via `devbox add`

this project also uses `just`.
any common task a human or agent might want to run should be defined in
`justfile` in a recipe.
the justfile is a "one place to look at commands i can run on this project"
