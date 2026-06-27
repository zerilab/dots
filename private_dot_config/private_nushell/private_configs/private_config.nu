# ============================================================
# BASE SETTINGS MODULE — config.nu
# Exported constant merged into main config.nu
# ============================================================

export const my_base_settings = {
    show_banner:                     false
    edit_mode:                       vi
    render_right_prompt_on_last_line: false
    bracketed_paste:                 true
    use_kitty_protocol:              false
    use_ansi_coloring:               true
    highlight_resolved_externals:    true

    float_precision:                 4
    datetime_format: {
        normal: "%Y-%m-%d %H:%M:%S"
        table:  "%Y-%m-%d"
    }

    table: {
        mode:        rounded
        index_mode:  always
        show_empty:  true
        padding:     { left: 1, right: 1 }
        trim: {
            methodology:   wrapping
            wrapping_try_keep_words: true
        }
    }

    cursor_shape: {
        vi_insert:  line
        vi_normal:  block
        emacs:      blink_line
    }

    history: {
        max_size:       50000
        sync_on_enter:  true
        file_format:    "sqlite"
        isolation:      false
    }

    completions: {
        case_sensitive: false
        quick:          true
        partial:        true
        algorithm:      "fuzzy"
        sort:           "smart"
        external: {
            enable:      true
            max_results: 100
            completer:   null
        }
    }

    shell_integration: {
        osc2:            true
        osc7:            true
        osc8:            true
        osc9_9:          false
        osc133:          true
        osc633:          true
        reset_application_mode: true
    }

    error_style: "fancy"

    footer_mode: 25   # show footer when table has more than 25 rows
}
