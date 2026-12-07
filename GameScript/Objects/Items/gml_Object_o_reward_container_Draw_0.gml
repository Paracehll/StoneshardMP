draw_self();
var add = 0;

if (image_index == 1)
    add = 49;

scr_drawMenuTitle(x + adaptiveTitleOffsetX + (sprite_width / 2), y + adaptiveTitleOffsetY + add, name);

if (Exp)
    scr_draw_text_transformed_shadow(x + 40, y + 40 + scr_font_shift(), ds_list_find_value(global.other_hover, 44) + ": " + string(Exp), 0.5, 0.5, 0, 16777215);
