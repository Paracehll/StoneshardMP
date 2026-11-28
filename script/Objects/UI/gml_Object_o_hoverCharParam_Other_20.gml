event_inherited();

with (owner)
{
    other.description = ds_list_find_value(o_characterBottomContainer.descriptionsList, number);
    other.bodypartsArray = ds_list_find_value(o_characterBottomContainer.paramsList, number);
}

scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");

if (bodypartsArray == -4)
    bodypartsHeight = 0;
else
    bodypartsHeight = (array_length(bodypartsArray) / 2) * fontDmgHeight;

if (bodypartsHeight)
    descriptionHeight += spaceHeight;

contentWidth = minWidth;
contentHeight = descriptionHeight + bodypartsHeight;
