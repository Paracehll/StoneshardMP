event_inherited();

with (owner)
{
    other.title = title;
    other.effects = effects;
    other.description = description;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
scr_colorTextCreate(effectsTextMap, effects, make_colour_rgb(157, 154, 154), minWidth, textScale);
effectsHeight = ds_map_find_value(effectsTextMap, "height");
description = scr_stringInsertLineBreaks(description, minWidth, global.f_dmg, textScale);
descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + effectsHeight + lineHeight + descriptionHeight;
