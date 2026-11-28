event_inherited();

with (owner)
{
    other.text = simpleHoverText;
    other.color = simpleHoverColor;
}

scr_colorTextCreate(textMap, text, color, minWidth, textScale);
contentWidth = ds_map_find_value(textMap, "width");
contentHeight = ds_map_find_value(textMap, "height");
