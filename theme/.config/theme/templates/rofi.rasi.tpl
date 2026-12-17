/* Gerado por ~/scripts/theme-set a partir de templates/rofi.rasi.tpl */
* {
    bg:        rgba({{ background_rgb }}, 0.98);
    bg-alt:    rgba({{ foreground_rgb }}, 0.06);
    fg:        {{ foreground }};
    fg-dim:    rgba({{ foreground_rgb }}, 0.55);
    accent:    {{ accent }};
    sel-bg:    rgba({{ accent_rgb }}, 0.16);

    font:             "JetBrainsMono Nerd Font 12";
    background-color: transparent;
    text-color:       @fg;
    margin: 0; padding: 0; spacing: 0;
}

window {
    location:         center;
    width:            640px;
    background-color: @bg;
    border:           2px;
    border-color:     @accent;
    border-radius:    12px;
}

mainbox {
    padding:  18px;
    spacing:  14px;
    children: [ inputbar, message, listview ];
}

inputbar {
    padding:          12px 16px;
    spacing:          12px;
    background-color: @bg-alt;
    border-radius:    10px;
    children:         [ textbox-search, prompt, entry ];
}
textbox-search { expand: false; str: "󰍉"; text-color: @accent; }
prompt { text-color: @fg-dim; }
entry {
    placeholder:       "Buscar…";
    placeholder-color: @fg-dim;
    cursor:            text;
}

message {
    padding:          10px 16px;
    background-color: @bg-alt;
    border-radius:    10px;
}
textbox { text-color: @fg-dim; }

listview {
    lines:        8;
    columns:      1;
    fixed-height: false;
    scrollbar:    false;
    spacing:      4px;
}

element {
    padding:       9px 14px;
    spacing:       14px;
    border-radius: 8px;
}
element normal.normal, element alternate.normal { background-color: transparent; text-color: @fg; }
element normal.active, element alternate.active { text-color: @accent; }
element normal.urgent, element alternate.urgent { text-color: {{ color1 }}; }
element selected.normal, element selected.active, element selected.urgent {
    background-color: @sel-bg;
    text-color:       @accent;
}
element-icon {
    size:           28px;
    vertical-align: 0.5;
}
element-text {
    text-color:     inherit;
    vertical-align: 0.5;
    highlight:      bold;
}
