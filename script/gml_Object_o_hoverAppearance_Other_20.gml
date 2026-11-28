event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = name;
    other.type = type;
    other.type = "";
    other.attributesArray = scr_hoversGetAttributes(attributes_data, global.attribute_order_all_without_damage);
    var _itemData = ds_map_find_value(global.consum_stat_data, idName);
    
    if (!__is_undefined(_itemData))
        other.attributesDuration = string_to_real(ds_map_find_value_ext(_itemData, "Duration", 0));
    
    other.middleText = gml_Script_detailed_items_process_hover(id, (partKey != "flag") ? "" : mid_text);
    other.description = desc;
}

if (title == "")
{
    titleWidth = 0;
    titleHeight = 0;
}
else
{
    titleWidth = minWidth - (guiParent.tierDraw ? (30 * surfaceScale) : 0);
    title = scr_stringInsertLineBreaks(title, titleWidth, global.f_digits, textScale);
    titleHeight = scr_stringGetHeightExt(title, titleWidth, global.f_digits, textScale);
}

typeHeight = (type == "") ? 0 : fontDmgHeight;
attributesHeight = 0;
var _attributesArrayLength = array_length(attributesArray);

if (_attributesArrayLength > 0)
{
    for (var _i = 0; _i < _attributesArrayLength; _i++)
        attributesHeight += ((array_length(attributesArray[_i]) / 2) * fontDmgHeight);
    
    attributesHeight += ((array_length(attributesArray) - 1) * spaceHeight);
}

if (middleText == "")
{
    __dsDebuggerMapClear(middleTextMap);
    middleHeight = 0;
}
else
{
    scr_colorTextCreate(middleTextMap, middleText, make_colour_rgb(157, 154, 154), minWidth, textScale);
    middleHeight = ds_map_find_value(middleTextMap, "height");
}

if (description == "N/A")
{
    descriptionHeight = 0;
}
else
{
    description = scr_stringInsertLineBreaks(description, minWidth, global.f_dmg, textScale);
    descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
}

if (attributesHeight)
{
    if (middleHeight)
        attributesHeight += spaceHeight;
}

if (attributesHeight || middleHeight)
{
    if (titleHeight || typeHeight)
        _linesHeight += lineHeight;
}

if (descriptionHeight)
{
    if (titleHeight || typeHeight || attributesHeight || middleHeight)
        _linesHeight += lineHeight;
}

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + attributesHeight + middleHeight + descriptionHeight + _linesHeight;
