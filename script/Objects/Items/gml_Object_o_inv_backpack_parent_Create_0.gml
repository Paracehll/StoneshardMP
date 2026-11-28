event_inherited();
scr_consum_atr(1);
draw_full_ico = true;
var _suffix = (scr_atr("sexKey") == "Female") ? "_female" : "";
char_sprite = __asset_get_index("s_char_" + idName + _suffix);

if (!sprite_exists(char_sprite))
    char_sprite = __asset_get_index("s_char_" + idName);

char_upper_sprite = __asset_get_index("s_char_upper_" + idName + _suffix);

if (!sprite_exists(char_upper_sprite))
    char_upper_sprite = __asset_get_index("s_char_upper_" + idName);
