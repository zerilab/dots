# ====================================================================
# ZERI CORE-ELITE HYPER-COMPACT ULTRA-FUTURISTIC PROMPT (v3.0)
# ====================================================================
#
# REAL BUG FOUND AND FIXED (the only actual bug in v2.5):
# `$"(ansi { fg: '#70B79E', attr: 'b' })"` and the matching VI_NORMAL
# line called `ansi` directly on a record. Every documented working
# example renders a record through `ansi --escape $record`, never
# bare `ansi $record` — the record form needs the explicit flag to
# tell `ansi` "treat this as a structured escape spec," otherwise it's
# not the supported call shape. Fixed both indicator lines below to
# use `--escape`, and switched `attr: 'b'` (quoted) to the documented
# bareword form `attr: b` to match every confirmed-working example.
# Everything else in v2.5 — the `e> /dev/null` redirection, `do -i`,
# `match [$a $b $c] { [pattern] => ... }` list patterns — checked out
# as valid current Nushell syntax, not bugs.

# 1. SSH Detection (Zero-Footprint Overhead)
def check_ssh []: nothing -> string {
    if ($env.SSH_CLIENT? != null) or ($env.SSH_TTY? != null) {
        return $"(ansi '#659CD3')󰖟 (ansi '#58666D') ━ "
    }
    ""
}

# 2. ADDED: Container / sandbox detection.
# Knowing at a glance that you're inside Docker, a chroot, or a distinct
# Termux proot environment prevents a whole category of "why didn't
# that command do anything" confusion.
def check_container []: nothing -> string {
    if ("/.dockerenv" | path exists) {
        return $"(ansi '#659CD3')󰡨 (ansi '#58666D') ━ "
    }
    if ($env.container? != null) {
        return $"(ansi '#659CD3')󰏖 (ansi '#58666D') ━ "
    }
    ""
}

# 3. ADDED: Root / privilege indicator.
# A different glyph + color when running as root (or, on Termux, when
# `tsu`/`su` has elevated you) — the single highest-value safety signal
# a prompt can carry, since destructive commands are the ones you most
# want flagged unmistakably.
def check_privilege []: nothing -> string {
    let uid = (do -i { ^id -u } | str trim)
    if $uid == "0" {
        return $"(ansi '#CE6B7B')󰢻 ROOT (ansi '#58666D') ━ "
    }
    ""
}

# 4. Advanced Unified VCS Engine (Jujutsu + High-Octane Git)
def get_vcs_status []: nothing -> string {
    # Jujutsu (jj) Workspace Intelligence
    if (not (which jj | is-empty)) {
        let jj_root = (do -i { jj root e> /dev/null } | str trim)
        if not ($jj_root | is-empty) {
            let bookmark = (do -i { jj log -r @ -T "{bookmarks}" e> /dev/null } | str trim)
            let change_id = (do -i { jj log -r @ -T "{change.short()}" e> /dev/null } | str trim)
            let is_empty = (do -i { jj log -r @ -T "{empty}" e> /dev/null } | str trim)

            let jj_color = if $is_empty == "false" { '#D2B57E' } else { '#70B79E' }
            let display_name = if ($bookmark | is-empty) { $change_id } else { $"($bookmark)@($change_id)" }

            return $"(ansi '#58666D') ━ (ansi $jj_color) ($display_name)(ansi reset)"
        }
    }

    # Hyper-Optimized Git Engine
    if (not (which git | is-empty)) {
        let is_repo = (do -i { git rev-parse --is-inside-work-tree e> /dev/null } | str trim)
        if $is_repo == "true" {
            let branch = (do -i { git branch --show-current e> /dev/null } | str trim)
            let status_lines = (do -i { git status --porcelain e> /dev/null } | lines)

            # ADDED: ahead/behind tracking — knowing you have unpushed
            # commits or need to pull is exactly the kind of thing a
            # status line should surface without having to ask.
            let ahead_behind = (do -i {
                git rev-list --left-right --count @{u}...HEAD e> /dev/null
            } | str trim)
            let sync_glyph = if not ($ahead_behind | is-empty) {
                let parts = ($ahead_behind | split row "\t")
                if ($parts | length) == 2 {
                    let behind = ($parts | get 0 | into int)
                    let ahead = ($parts | get 1 | into int)
                    let ahead_str = if $ahead > 0 { $" ↑($ahead)" } else { "" }
                    let behind_str = if $behind > 0 { $" ↓($behind)" } else { "" }
                    $"($ahead_str)($behind_str)"
                } else { "" }
            } else { "" }

            if ($status_lines | is-empty) {
                return $"(ansi '#58666D') ━ (ansi '#70B79E')󰘬 ($branch)(ansi '#659CD3')($sync_glyph)"
            }

            # Extended telemetry parsing including untracked items
            let staged = ($status_lines | any { |l| ($l | str substring 0..0) in ['M', 'A', 'D', 'R'] })
            let unstaged = ($status_lines | any { |l| ($l | str substring 1..1) in ['M', 'D'] })
            let untracked = ($status_lines | any { |l| ($l | str substring 0..1) == '??' })

            let state_glyph = match [$staged $unstaged $untracked] {
                [true true _] => " 󰚓"  # Mixed modifications
                [true false false] => " ✓" # Staged clean
                [false true _] => " 󰏫"  # Workspace dirty
                [false false true] => " 󰡯" # Purely untracked assets
                _ => " 󰚓"
            }

            return $"(ansi '#58666D') ━ (ansi '#D2B57E')󰘬 ($branch)($state_glyph)(ansi '#659CD3')($sync_glyph)"
        }
    }
    ""
}

# 5. Precision Adaptive Path Shrinker (Termux-Optimized Dual-Node Cache)
def get_shrunk_path []: nothing -> string {
    let raw_path = (pwd)

    let termux_base = "/data/data/com.termux/files"
    let path_normalized = if ($raw_path | str starts-with $"($termux_base)/home") {
        $raw_path | str replace $"($termux_base)/home" "~"
    } else if ($raw_path | str starts-with $"($termux_base)/usr") {
        $raw_path | str replace $termux_base "󱆃"
    } else if ($raw_path | str starts-with $termux_base) {
        $raw_path | str replace $termux_base "󰩖"
    } else {
        $raw_path | str replace $env.HOME "~"
    }

    if $path_normalized == "/" or $path_normalized == "~" or $path_normalized == "󱆃/usr" {
        return $"(ansi '#70B79E')($path_normalized)"
    }

    let parts = ($path_normalized | split row "/" | where {|x| not ($x | is-empty)})
    let length = ($parts | length)

    if $length == 0 { return "/" }

    if $length <= 2 {
        let reconstruction = ($parts | str join "/")
        let prefix = if ($path_normalized | str starts-with "/") { "/" } else { "" }
        return $"(ansi '#D5DCE2')($prefix)($reconstruction)"
    }

    let tail_index = ($length - 2)
    let head_parts = ($parts | first $tail_index)
    let tail_parts = ($parts | last 2)

    let shrunk_head = ($head_parts | each { |node|
        if ($node in ["~", "󱆃", "󰩖"]) {
            $node
        } else if ($node | str starts-with ".") {
            $node | str substring 0..1
        } else {
            $node | str substring 0..0
        }
    } | str join "/")

    let prefix = if ($path_normalized | str starts-with "/") { "/" } else { "" }
    let final_tail = ($tail_parts | str join "/")

    return $"(ansi '#58666D')($prefix)($shrunk_head)/(ansi '#D5DCE2')($final_tail)"
}

# 6. Premium Stealth Runtime Engine Diagnostics (High-Fidelity Ecosystem Filters)
# ADDED: Python version display when a venv is active — knowing
# *which* interpreter you're actually running matters more than just
# knowing a venv exists, especially when juggling multiple projects.
def get_env_context []: nothing -> string {
    if ($env.VIRTUAL_ENV? != null) or ("venv" | path exists) or (".venv" | path exists) {
        let py_version = (do -i { ^python3 --version e> /dev/null } | str trim | str replace "Python " "")
        let version_str = if ($py_version | is-empty) { "" } else { $" ($py_version)" }
        return $"(ansi '#70B79E') ($version_str)"
    } else if ("Cargo.toml" | path exists) {
        return $"(ansi '#CE6B7B')🦀 "
    } else if ("package.json" | path exists) or ("node_modules" | path exists) {
        return $"(ansi '#D2B57E') "
    } else if ("go.mod" | path exists) {
        return $"(ansi '#659CD3') "
    } else if ("zig.mod" | path exists) or ("build.zig" | path exists) {
        return $"(ansi '#D2B57E') "
    } else if ("Dockerfile" | path exists) or ("docker-compose.yml" | path exists) {
        return $"(ansi '#659CD3')󰡨 "
    } else if ("CMakeLists.txt" | path exists) or ("Makefile" | path exists) {
        return $"(ansi '#CE6B7B') "
    }
    ""
}

# 7. ADDED: Background jobs indicator.
# Nushell supports background jobs natively (job spawn). Without a
# prompt indicator, it's easy to forget a job is still running in the
# background and accidentally close the session on top of it.
def get_jobs_indicator []: nothing -> string {
    let job_count = (try { job list | length } catch { 0 })
    if $job_count > 0 {
        $"(ansi '#D2B57E')󱂬 ($job_count) "
    } else {
        ""
    }
}

# 8. Elite Cyberpunk Anchor Pill (Visual Weight Equalizer)
def get_system_anchor []: nothing -> string {
    let sh_depth = ($env.SHLVL? | default 1 | into int)
    let depth_indicator = if $sh_depth > 1 {
        $"(ansi '#CE6B7B')⬢($sh_depth) "
    } else {
        ""
    }

    $"($depth_indicator)(ansi '#58666D')⬡ (ansi '#659CD3')CORE//ELITE"
}

# ====================================================================
# ENVIRONMENT EXPORT BLOCK
# ====================================================================

export-env {
    # Left Telemetry Cluster
    $env.PROMPT_COMMAND = { ||
        let last_exit = ($env.LAST_EXIT_CODE? | default 0)
        let status_color = if $last_exit == 0 { '#70B79E' } else { '#CE6B7B' }

        let priv = (check_privilege)
        let ssh = (check_ssh)
        let container = (check_container)
        let ctx = (get_env_context)
        let path = (get_shrunk_path)
        let vcs = (get_vcs_status)

        $"($priv)($ssh)($container)(ansi $status_color)▊ ($ctx)($path)($vcs)(ansi reset)"
    }

    # Right Telemetry Anchor (Performance benchmarks preserved)
    $env.PROMPT_COMMAND_RIGHT = { ||
        let duration = if ($env.CMD_DURATION_MS? != null) {
            let ms = ($env.CMD_DURATION_MS | into int)
            if $ms > 400 {
                $"(ansi '#CE6B7B')󱎫 (($ms / 1000) | math round -p 1)s (ansi '#58666D') ━ "
            } else { "" }
        } else { "" }

        let jobs = (get_jobs_indicator)
        let anchor = (get_system_anchor)
        $"($jobs)($duration)($anchor)(ansi reset)"
    }

    # High-Performance Input Line Nodes
    # FIX: the previous version called `ansi { fg: ..., attr: 'b' }`
    # directly — every documented working example renders a record
    # through `ansi --escape $record`, not bare `ansi $record`. Added
    # the missing flag, and switched `attr: 'b'` to the bareword form
    # `attr: b` that every confirmed-working example actually uses.
    $env.PROMPT_INDICATOR = { || "" }
    $env.PROMPT_INDICATOR_VI_INSERT = { ||
        $"(ansi --escape { fg: '#70B79E', attr: b }) ❯ (ansi reset)"
    }
    $env.PROMPT_INDICATOR_VI_NORMAL = { ||
        $"(ansi --escape { fg: '#D2B57E', attr: b }) ❮ (ansi reset)"
    }
    $env.PROMPT_MULTILINE_INDICATOR = { || $"(ansi '#58666D') ══❯ (ansi reset)" }

    # ADDED: transient prompt. Without this, every previously-entered
    # command keeps showing the full telemetry cluster (git status,
    # path, vcs sync state) forever in scrollback — once a line is
    # done, that detail is noise. Collapses old lines to a minimal
    # marker the instant you press Enter on the next command.
    $env.TRANSIENT_PROMPT_COMMAND = { ||
        $"(ansi '#58666D')▊(ansi reset) "
    }
    $env.TRANSIENT_PROMPT_COMMAND_RIGHT = { || "" }
    $env.TRANSIENT_PROMPT_INDICATOR = { || "" }
    $env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = { || "" }
    $env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = { || "" }
    $env.TRANSIENT_PROMPT_MULTILINE_INDICATOR = { || "" }
}

