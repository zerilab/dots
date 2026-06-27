# ============================================================
# ALIAS MODULE — alias.nu
# Stack: gopass · jj · chezmoi · nvim · nushell · bat · yazi
# ============================================================

# ── Navigation ───────────────────────────────────────────────
export alias ..   = cd ..
export alias ...  = cd ../..
export alias .... = cd ../../..

# ── Core editors / pagers ────────────────────────────────────
export alias nv   = nvim
export alias nvi  = nvim -p                      # open multiple files in tabs
export alias nvd  = nvim -d                      # diff mode
export alias bt   = bat --style=plain --paging=never
export alias btp  = bat --style=full --paging=always
export alias btl  = bat --style=numbers,changes  # line numbers + git changes

# ── File manager ─────────────────────────────────────────────
export alias yz   = yazi
export alias zj   = zellij

# ── Chezmoi ──────────────────────────────────────────────────
export alias cz    = chezmoi
export alias cza   = chezmoi add
export alias czap  = chezmoi apply
export alias czd   = chezmoi diff
export alias cze   = chezmoi edit
export alias czcd  = chezmoi cd
export alias czs   = chezmoi status
export alias czup  = chezmoi update
export alias czdr  = chezmoi doctor

# ── Gopass ───────────────────────────────────────────────────
export alias gp    = gopass show -c              # show + copy to clipboard
export alias gps   = gopass show                 # show without copy
export alias gl    = gopass list
export alias gi    = gopass insert
export alias gie   = gopass insert --echo        # insert with visible input
export alias ge    = gopass edit
export alias gg    = gopass generate
export alias ggc   = gopass generate --clip      # generate + copy
export alias gf    = gopass find
export alias grm   = gopass rm
export alias gmv   = gopass mv
export alias gcp   = gopass cp
export alias gsy   = gopass sync
export alias gau   = gopass audit
export alias gver  = gopass version

# ── Jujutsu (jj) ─────────────────────────────────────────────
export alias jl    = jj log -r "stack()"
export alias jla   = jj log -r "all()"
export alias jlm   = jj log -r "mine()"
export alias jlu   = jj log -r "unpushed()"
export alias js    = jj status
export alias jd    = jj diff
export alias jds   = jj diff --stat
export alias jn    = jj new
export alias jnm   = jj new -m
export alias je    = jj edit
export alias jdesc = jj describe
export alias jsq   = jj squash
export alias jsqi  = jj squash --interactive
export alias jab   = jj abandon
export alias jrb   = jj rebase -d trunk()
export alias jf    = jj git fetch
export alias jp    = jj git push
export alias jpf   = jj git push --force-with-lease
export alias ju    = jj op undo
export alias jol   = jj op log
export alias jfix  = jj fix
export alias jbk   = jj bookmark create
export alias jbkl  = jj bookmark list
export alias jbkd  = jj bookmark delete

# ── GPG ──────────────────────────────────────────────────────
export alias gpgls  = gpg --list-secret-keys --keyid-format=long
export alias gpglk  = gpg --list-keys --keyid-format=long
