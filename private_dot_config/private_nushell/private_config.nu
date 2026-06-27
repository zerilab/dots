# ============================================================
# MAIN ORCHESTRATOR — ~/.config/nushell/config.nu
# Assembles all modules; nothing defined here directly
# ============================================================

# ── 1. Import modules ─────────────────────────────────────────
use ~/.config/nushell/configs/themes/zeri_core-elite.nu zeri_dark
use ~/.config/nushell/configs/config.nu       my_base_settings
use ~/.config/nushell/configs/keybindings.nu  my_keybindings
use ~/.config/nushell/configs/alias.nu        *
use ~/.config/nushell/configs/prompt.nu *
# ── 2. Merge config ───────────────────────────────────────────
$env.config = (
    $env.config
    | merge $my_base_settings
    | merge {
        color_config: $zeri_dark
        keybindings:  $my_keybindings
        menus: [
            {
                name:    "completion_menu"
                only_buffer_difference: false
                marker:  "| "
                type: {
                    layout:       "columnar"
                    columns:      4
                    col_padding:  2
                }
                style: {
                    text:                  green
                    selected_text:         { attr: "r" }
                    description_text:      yellow
                    match_text:            { attr: "b" }
                    selected_match_text:   { attr: "br" }
                }
            }
            {
                name:    "history_menu"
                only_buffer_difference: true
                marker:  "? "
                type: {
                    layout:      "list"
                    page_size:   20
                }
                style: {
                    text:             green
                    selected_text:    { attr: "r" }
                    description_text: yellow
                }
            }
            {
                name:    "help_menu"
                only_buffer_difference: true
                marker:  "? "
                type: {
                    layout:          "description"
                    columns:         4
                    col_padding:     2
                    selection_rows:  4
                    description_rows: 10
                }
                style: {
                    text:             green
                    selected_text:    { attr: "r" }
                    description_text: yellow
                }
            }
        ]
    }
)

# ── 3. Environment ────────────────────────────────────────────
$env.EDITOR  = "nvim"
$env.VISUAL  = "nvim"
$env.TERM    = "xterm-256color"
$env.SHELL   = "/data/data/com.termux/files/usr/bin/nu"

# Gopass
$env.GOPASS_NO_NOTIFY    = "1"
$env.GOPASS_GPG_OPTS     = "--quiet --no-tty --batch --use-agent"
$env.PASSWORD_STORE_DIR  = $"($env.HOME)/.local/share/gopass/stores/root"

# Jujutsu
$env.JJ_CONFIG           = $"($env.HOME)/.config/jj/config.toml"
$env.JJ_EDITOR           = "nvim"

# GPG — must happen before gpg-agent launch
$env.GPG_TTY             = (^tty | str trim)
$env.UPDATE_PINENTRY     = "1"


# ── 5. PATH extensions ────────────────────────────────────────
$env.PATH = (
    $env.PATH
    | split row (char esep)
    | prepend [
        $"($env.HOME)/.local/bin"
        $"($env.HOME)/.cargo/bin"
        "/data/data/com.termux/files/usr/bin"
    ]
    | uniq
)
