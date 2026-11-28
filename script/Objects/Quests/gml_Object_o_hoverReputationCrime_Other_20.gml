event_inherited();

with (owner)
{
    other.title = title;
    other.type = type;
    other.typeColor = typeColor;
    other.description = description;
}

title = scr_stringInsertLineBreaks(title, minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
typeHeight = fontDmgHeight;
typeHeight = fontDmgHeight;
scr_colorTextCreate(descriptionTextMap, description, 16777215, minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + lineHeight + descriptionHeight;
