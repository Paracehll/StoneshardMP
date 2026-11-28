event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = scr_stringTransform(scr_globaltile_dungeon_get("dungeon_name", gridX, gridY, "N/A"), true);
    other.dangerLevel = -1;
    other.modificationsText = "N/A";
    other.description = "N/A";
    
    if (!scr_globalmapFogExists(gridX, gridY) && scr_globaltile_get("isOpen", gridX, gridY, false))
    {
        other.dangerLevel = scr_globalmapGetDangerLevel(scr_globaldungeonTierGet(gridX, gridY));
        
        if (cartPathTextDataArray == -1)
        {
            if (scr_caravanUpgradeIsOpen("Info") || scr_globaltile_dungeon_get("dungeon_modification_show", gridX, gridY, false))
            {
                var _modificationKey = scr_globaltile_dungeon_get("dungeon_modification", gridX, gridY, "N/A");
                
                if (_modificationKey != "N/A")
                {
                    other.modificationsText = ds_map_find_value_ext(global.location_dungeon_modifier_text, "effects", "N/A") + scr_actionsLogGetSymbol("colon") + "\n";
                    other.modificationsText += ("~r~" + ds_map_find_value_ext(global.location_dungeon_modifier_text, _modificationKey, "modificationKey[" + string(_modificationKey) + "]") + "~/~");
                }
            }
            
            other.description = scr_glmap_getDescription(gridX, gridY);
        }
    }
    
    if (cartPathTextDataArray != -1)
        other.cartPathTextDataArray = cartPathTextDataArray;
}

if (dangerLevel != -1)
    dangerWidth = array_get(scr_dungeonDangerGetSize(dangerLevel, 2, surfaceScale), 0);

var _maxWidth = 200 * surfaceScale;
var _titleWidth = scr_stringGetWidth(title, global.f_dmg, textScale);
var _modificationsWidth = 0;
var _descriptionWidth = 0;
var _cartPathTextDataWidth = 0;

if (dangerWidth > 0)
    _titleWidth += ((10 * surfaceScale) + dangerWidth);

if (modificationsText != "N/A")
{
    scr_colorTextCreate(modificationsTextMap, modificationsText, 16777215, _maxWidth, textScale);
    _modificationsWidth = ds_map_find_value(modificationsTextMap, "width");
    __dsDebuggerMapClear(modificationsTextMap);
}

if (description != "N/A")
{
    scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), _maxWidth, textScale);
    _descriptionWidth = ds_map_find_value(descriptionTextMap, "width");
    __dsDebuggerMapClear(descriptionTextMap);
}

if (cartPathTextDataArray != -1)
    _cartPathTextDataWidth = array_get(scr_hoversCartPathTextDataGetSize(cartPathTextDataArray, _maxWidth, fontDmgHeight, spaceHeight, textScale, surfaceScale), 0);

contentWidth = max(_titleWidth, _modificationsWidth, _descriptionWidth, _cartPathTextDataWidth);
titleHeight = scr_stringGetHeight(title, global.f_dmg, textScale);

if (modificationsText == "N/A")
{
    __dsDebuggerMapClear(modificationsTextMap);
    modificationsHeight = 0;
}
else
{
    scr_colorTextCreate(modificationsTextMap, modificationsText, 16777215, contentWidth, textScale);
    modificationsHeight = ds_map_find_value(modificationsTextMap, "height");
    _linesHeight += lineHeight;
}

if (description == "N/A")
{
    __dsDebuggerMapClear(descriptionTextMap);
    descriptionHeight = 0;
}
else
{
    scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), contentWidth, textScale);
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

contentHeight = titleHeight + modificationsHeight + descriptionHeight + cartPathTextDataHeight + _linesHeight;
