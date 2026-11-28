event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = scr_stringTransform(scr_glmap_getTitle(gridX, gridY), true);
    
    if (cartPathTextDataArray == -1)
        other.description = scr_glmap_getDescription(gridX, gridY);
    else
        other.cartPathTextDataArray = cartPathTextDataArray;
}

var _maxWidth = 200 * surfaceScale;
var _titleWidth = scr_stringGetWidth(title, global.f_dmg, textScale);
var _descriptionWidth = 0;
var _cartPathTextDataWidth = 0;

if (description != "N/A")
{
    scr_colorTextCreate(descriptionTextMap, description, descriptionColor, _maxWidth, textScale);
    _descriptionWidth = ds_map_find_value(descriptionTextMap, "width");
    __dsDebuggerMapClear(descriptionTextMap);
}

if (cartPathTextDataArray != -1)
    _cartPathTextDataWidth = array_get(scr_hoversCartPathTextDataGetSize(cartPathTextDataArray, _maxWidth, fontDmgHeight, spaceHeight, textScale, surfaceScale), 0);

contentWidth = max(_titleWidth, _descriptionWidth, _cartPathTextDataWidth);
title = scr_stringInsertLineBreaks(title, contentWidth, global.f_dmg, textScale);
titleHeight = scr_stringGetHeight(title, global.f_dmg, textScale);

if (description == "N/A")
{
    __dsDebuggerMapClear(descriptionTextMap);
    descriptionHeight = 0;
}
else
{
    scr_colorTextCreate(descriptionTextMap, description, descriptionColor, contentWidth, textScale);
    descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
    _linesHeight += lineHeight;
}

if (cartPathTextDataArray == -1)
{
    cartPathTextDataHeight = 0;
}
else
{
    cartPathTextDataHeight = array_get(scr_hoversCartPathTextDataGetSize(cartPathTextDataArray, contentWidth, fontDmgHeight, spaceHeight, textScale, surfaceScale), 1);
    _linesHeight += lineHeight;
}

contentHeight = titleHeight + descriptionHeight + cartPathTextDataHeight + _linesHeight;
