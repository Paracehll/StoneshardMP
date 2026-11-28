event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = scr_stringTransform(scr_glmap_getTitle(gridX, gridY), true);
    
    if (cartPathTextDataArray == -1)
    {
        var _featuresArray = scr_glmap_getFeatures(gridX, gridY);
        var _featuresArrayLength = array_length(_featuresArray);
        
        if (_featuresArrayLength)
        {
            other.featuresText = "~w~" + ds_map_find_value(global.location_titles, "Features") + scr_actionsLogGetSymbol("colon") + "~/~" + "\n";
            
            for (var _i = 0; _i < _featuresArrayLength; _i++)
            {
                other.featuresText += ds_map_find_value_ext(global.location_titles, _featuresArray[_i], "N/A");
                
                if ((_i + 1) != _featuresArrayLength)
                    other.featuresText += "\n";
            }
        }
        else
        {
            other.featuresText = "N/A";
        }
        
        other.description = scr_glmap_getDescription(gridX, gridY);
        other.descriptionColor = make_colour_rgb(149, 121, 106);
    }
    else
    {
        other.cartPathTextDataArray = cartPathTextDataArray;
    }
}

var _maxWidth = 200 * surfaceScale;
var _titleWidth = scr_stringGetWidth(title, global.f_dmg, textScale);
var _featuresWidth = 0;
var _descriptionWidth = 0;
var _cartPathTextDataWidth = 0;

if (featuresText != "N/A")
{
    scr_colorTextCreate(featuresTextMap, featuresText, make_colour_rgb(149, 121, 106), _maxWidth, textScale);
    _featuresWidth = ds_map_find_value(featuresTextMap, "width");
    __dsDebuggerMapClear(featuresTextMap);
}

if (description != "N/A")
{
    scr_colorTextCreate(descriptionTextMap, description, descriptionColor, _maxWidth, textScale);
    _descriptionWidth = ds_map_find_value(descriptionTextMap, "width");
    __dsDebuggerMapClear(descriptionTextMap);
}

if (cartPathTextDataArray != -1)
    _cartPathTextDataWidth = array_get(scr_hoversCartPathTextDataGetSize(cartPathTextDataArray, _maxWidth, fontDmgHeight, spaceHeight, textScale, surfaceScale), 0);

contentWidth = max(_titleWidth, _featuresWidth, _descriptionWidth, _cartPathTextDataWidth);
titleHeight = scr_stringGetHeight(title, global.f_dmg, textScale);

if (featuresText == "N/A")
{
    __dsDebuggerMapClear(featuresTextMap);
    featuresHeight = 0;
}
else
{
    scr_colorTextCreate(featuresTextMap, featuresText, make_colour_rgb(149, 121, 106), contentWidth, textScale);
    featuresHeight = ds_map_find_value(featuresTextMap, "height");
    _linesHeight += lineHeight;
}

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

contentHeight = titleHeight + featuresHeight + descriptionHeight + cartPathTextDataHeight + _linesHeight;
