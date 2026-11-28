event_inherited();

with (owner)
{
    other.title = scr_loot_name(id);
    other.titleColor = scr_loot_color(id);
    other.description = (object_index == o_inv_bottle) ? ds_list_find_value(global.other_hover, 13) : ds_list_find_value(global.other_hover, 15);
}

titleWidth = minWidth - (guiParent.tierDraw ? (30 * surfaceScale) : 0);
title = scr_stringInsertLineBreaks(title, titleWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, titleWidth, global.f_digits, textScale);
description = scr_stringInsertLineBreaks(description, minWidth, global.f_dmg, textScale);
descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
