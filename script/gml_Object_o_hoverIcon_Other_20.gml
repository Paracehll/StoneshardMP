event_inherited();

with (owner)
{
    other.title = title;
    other.description = description;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
