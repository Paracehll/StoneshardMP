event_inherited();
var _linesHeight = 0;

with (owner)
{
}

titleHeight = scr_stringGetHeight(title, global.f_dmg, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
_linesHeight += lineHeight;
contentWidth = minWidth;
contentHeight = titleHeight + descriptionHeight + _linesHeight;
