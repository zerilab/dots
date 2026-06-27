# # ============================================================
# KEYBINDINGS MODULE — keybindings.nu
# Full vi-matrix with all missing bindings restored
# ============================================================

export const my_keybindings = [

    # ── 1. History navigation ─────────────────────────────────
    {
        name:     "history_previous"
        modifier: "control"
        keycode:  "char_p"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "Up" }
    }
    {
        name:     "history_next"
        modifier: "control"
        keycode:  "char_n"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "Down" }
    }
    {
        name:     "history_up_arrow"
        modifier: "none"
        keycode:  "up"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "Up" }
    }
    {
        name:     "history_down_arrow"
        modifier: "none"
        keycode:  "down"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "Down" }
    }
    {
        name:     "history_search_recursive"
        modifier: "control"
        keycode:  "char_r"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "SearchHistory" }
    }
    {
        name:     "history_menu_popup"
        modifier: "control"
        keycode:  "char_g"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "Menu" name: "history_menu" }
    }

    # ── 2. Completion menus ───────────────────────────────────
    {
        name:     "menu_completions_trigger"
        modifier: "none"
        keycode:  "tab"
        mode:     ["vi_insert"]
        event: {
            until: [
                { send: "Menu" name: "completion_menu" }
                { send: "MenuNext" }
            ]
        }
    }
    {
        name:     "menu_completions_prev"
        modifier: "shift"
        keycode:  "backtab"
        mode:     ["vi_insert"]
        event:    { send: "MenuPrevious" }
    }

    # ── 3. Line editing ───────────────────────────────────────
    {
        name:     "edit_undo"
        modifier: "control"
        keycode:  "char_z"
        mode:     ["vi_insert"]
        event:    { edit: Undo }
    }
    {
        name:     "edit_redo"
        modifier: "control"
        keycode:  "char_y"
        mode:     ["vi_insert"]
        event:    { edit: Redo }
    }
    {
        name:     "edit_cut_word_left"
        modifier: "control"
        keycode:  "char_w"
        mode:     ["vi_insert"]
        event:    { edit: CutWordLeft }
    }
    {
        name:     "edit_cut_word_right"
        modifier: "alt"
        keycode:  "char_d"
        mode:     ["vi_insert"]
        event:    { edit: CutWordRight }
    }
    {
        name:     "edit_cut_line_left"
        modifier: "control"
        keycode:  "char_u"
        mode:     ["vi_insert"]
        event:    { edit: CutFromStart }
    }
    {
        name:     "edit_cut_to_end"
        modifier: "control"
        keycode:  "char_k"
        mode:     ["vi_insert"]
        event:    { edit: CutToEnd }
    }
    {
        name:     "edit_move_home"
        modifier: "control"
        keycode:  "char_a"
        mode:     ["vi_insert"]
        event:    { edit: MoveToLineStart }
    }
    {
        name:     "edit_move_end"
        modifier: "control"
        keycode:  "char_e"
        mode:     ["vi_insert"]
        event:    { edit: MoveToLineEnd }
    }
    {
        name:     "edit_home_key"
        modifier: "none"
        keycode:  "home"
        mode:     ["vi_insert", "vi_normal"]
        event:    { edit: MoveToLineStart }
    }
    {
        name:     "edit_end_key"
        modifier: "none"
        keycode:  "end"
        mode:     ["vi_insert", "vi_normal"]
        event:    { edit: MoveToLineEnd }
    }
    {
        name:     "edit_move_word_left"
        modifier: "alt"
        keycode:  "left"
        mode:     ["vi_insert"]
        event:    { edit: MoveWordLeft }
    }
    {
        name:     "edit_move_word_right"
        modifier: "alt"
        keycode:  "right"
        mode:     ["vi_insert"]
        event:    { edit: MoveWordRight }
    }

    # ── 4. Accept suggestion (like fish/zsh) ──────────────────
    {
        name:     "accept_suggestion"
        modifier: "control"
        keycode:  "char_f"
        mode:     ["vi_insert"]
        event:    { send: "HistoryHintComplete" }
    }
    {
        name:     "accept_suggestion_word"
        modifier: "alt"
        keycode:  "right"
        mode:     ["vi_insert"]
        event:    { send: "HistoryHintWordComplete" }
    }

    # ── 5. Canvas / screen ────────────────────────────────────
    {
        name:     "canvas_clear_screen"
        modifier: "control"
        keycode:  "char_l"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "ClearScreen" }
    }
    {
        name:     "canvas_open_editor"
        modifier: "control"
        keycode:  "char_o"
        mode:     ["vi_insert", "vi_normal"]
        event:    { send: "OpenEditor" }
    }

    # ── 6. Fallback safety bindings ───────────────────────────
    {
        name:     "fallback_backspace"
        modifier: "none"
        keycode:  "backspace"
        mode:     ["vi_insert"]
        event:    { edit: Backspace }
    }
    {
        name:     "fallback_ctrl_backspace"
        modifier: "control"
        keycode:  "backspace"
        mode:     ["vi_insert"]
        event:    { edit: CutWordLeft }
    }
    {
        name:     "fallback_escape"
        modifier: "none"
        keycode:  "escape"
        mode:     ["vi_insert"]
        event:    { send: "Escape" }
    }
    {
        name:     "fallback_enter"
        modifier: "none"
        keycode:  "enter"
        mode:     ["vi_insert"]
        event:    { send: "Enter" }
    }
]
