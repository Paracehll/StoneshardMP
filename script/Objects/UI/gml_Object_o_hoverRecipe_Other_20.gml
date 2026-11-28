event_inherited();
var _linesHeight = 0;
var _componentsList = -1;

with (owner)
{
    other.title = name;
    other.type = type;
    other.attributesArray = scr_hoversGetAttributes(attributes_data, global.attribute_order_all_without_damage);
    var _itemData = ds_map_find_value(global.consum_stat_data, idName);
    
    if (!__is_undefined(_itemData))
        other.attributesDuration = string_to_real(ds_map_find_value_ext(_itemData, "Duration", 0));
    
    other.middleText = mid_text;
    other.description = desc;
    _componentsList = check_components_list;
}

componentsTextArray = [];
additivesTextArray = [];
var _componentsListSize = ds_list_size(_componentsList);

for (var _i = 0; _i < _componentsListSize; _i += 4)
{
    var _componentText = ds_list_find_value(_componentsList, _i + 1);
    var _componentTextHeight = scr_stringGetHeightExt(_componentText, componentTextWidth, global.f_dmg, textScale);
    var _componentRequired = ds_list_find_value(_componentsList, _i + 2);
    var _componentExists = ds_list_find_value(_componentsList, _i + 3);
    
    if (_componentRequired)
        array_push(componentsTextArray, _componentText, _componentTextHeight, _componentExists);
    else
        array_push(additivesTextArray, _componentText, _componentTextHeight, _componentExists);
}

componentsTextArrayLength = array_length(componentsTextArray);
additivesTextArrayLength = array_length(additivesTextArray);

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

componentsHeight = 0;

for (var _i = 0; _i < componentsTextArrayLength; _i += 3)
    componentsHeight += componentsTextArray[_i + 1];

if (additivesTextArrayLength > 0)
{
    var _commaEnum = scr_actionsLogGetSymbol("commaEnum");
    var _space = scr_actionsLogGetSpace();
    var _additivesText = ds_list_find_value(global.inv_text, 70) + scr_actionsLogGetSymbol("colon") + _space;
    
    for (var _i = 0; _i < additivesTextArrayLength; _i += 3)
    {
        if (_i > 0)
            _additivesText += (_commaEnum + _space);
        
        _additivesText += ("~bl~" + additivesTextArray[_i] + "~/~");
    }
    
    scr_colorTextCreate(additivesTextMap, _additivesText, 16777215, minWidth, textScale);
    additivesHeight = ds_map_find_value(additivesTextMap, "height");
}
else
{
    __dsDebuggerMapClear(additivesTextMap);
    additivesHeight = 0;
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

if (componentsHeight)
{
    if (additivesHeight)
        componentsHeight += spaceHeight;
}

if (componentsHeight || additivesHeight)
{
    if (titleHeight || typeHeight || attributesHeight || middleHeight)
        _linesHeight += lineHeight;
}

if (descriptionHeight)
{
    if (titleHeight || typeHeight || attributesHeight || middleHeight || componentsHeight || additivesHeight)
        _linesHeight += lineHeight;
}

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + attributesHeight + middleHeight + componentsHeight + additivesHeight + descriptionHeight + _linesHeight;
