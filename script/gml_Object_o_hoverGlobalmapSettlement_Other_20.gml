event_inherited();
var _linesHeight = 0;

with (owner)
{
    other.title = scr_stringTransform(scr_glmap_getTitle(gridX, gridY), true);
    
    if (!scr_globalmapFogExists(gridX, gridY) && scr_globaltile_get("isOpen", gridX, gridY, false))
    {
        var _ownerLocationDataStruct = scr_glmap_getOwnerLocation(gridX, gridY);
        var _ownerLocationX = _ownerLocationDataStruct.x;
        var _ownerLocationY = _ownerLocationDataStruct.y;
        var _factionKey = scr_globaltile_get("Fraction", _ownerLocationX, _ownerLocationY, "N/A");
        var _repTierKey = scr_globaltile_reputation_get_tier(_ownerLocationX, _ownerLocationY);
        
        if (_factionKey != "N/A")
        {
            other.factionIcon = __asset_get_index("s_journal_rep_icon_" + _factionKey);
            
            if (other.factionIcon == -1)
                other.factionIcon = 6917;
        }
        
        other.repTierName = scr_actionsLogGetWord(_repTierKey);
        other.repTierColor = scr_settlementReputationTierGetColor(_repTierKey);
        
        if (cartPathTextDataArray == -1)
            other.resourcesArray = scr_globaltile_get("resources", gridX, gridY, -1);
        
        if (scr_caravanUpgradeIsOpen("Info"))
        {
            var _contractsArray = scr_village_get_contracts_name(gridX, gridY);
            var _contractsArrayLength = array_length(_contractsArray);
            
            if (_contractsArrayLength == 0)
            {
                other.contractsText = "N/A";
            }
            else
            {
                other.contractsText = "~y~" + ds_map_find_value_ext(global.location_dungeon_modifier_text, "contracts", "N/A") + scr_actionsLogGetSymbol("colon") + "~/~";
                
                for (var _i = 0; _i < _contractsArrayLength; _i++)
                    other.contractsText += ("\n" + _contractsArray[_i]);
            }
            
            var _situationsArray = scr_globaltile_situations_get(gridX, gridY);
            var _situationsArrayLength = array_length(_situationsArray);
            
            if (_situationsArrayLength == 0)
            {
                other.situationsText = "N/A";
            }
            else
            {
                other.situationsText = "~y~" + ds_map_find_value_ext(global.location_dungeon_modifier_text, "situations", "N/A") + scr_actionsLogGetSymbol("colon") + "~/~";
                
                for (var _i = 0; _i < _situationsArrayLength; _i++)
                    other.situationsText += ("\n" + ds_map_find_value_ext(global.rep_situation_titles, _situationsArray[_i], "N/A"));
            }
        }
    }
    
    if (cartPathTextDataArray == -1)
    {
        other.description = scr_glmap_getDescription(gridX, gridY);
        other.descriptionColor = make_colour_rgb(149, 121, 106);
    }
    else
    {
        other.cartPathTextDataArray = cartPathTextDataArray;
    }
}

if (factionIcon == -1)
    factionIconWidth = 0;
else
    factionIconWidth = (sprite_get_width(factionIcon) * surfaceScale) + scr_stringGetWidth(" ", global.f_dmg, textScale);

var _maxWidth = 200 * surfaceScale;
var _titleWidth = factionIconWidth + scr_stringGetWidth(title, global.f_dmg, textScale);
var _contractsWidth = 0;
var _situationsWidth = 0;
var _descriptionWidth = 0;
var _cartPathTextDataWidth = 0;

if (repTierName != "N/A")
    _titleWidth += ((10 * surfaceScale) + scr_stringGetWidth(repTierName, global.f_dmg, textScale));

if (contractsText != "N/A")
{
    scr_colorTextCreate(contractsTextMap, contractsText, 16777215, _maxWidth, textScale);
    _contractsWidth = ds_map_find_value(contractsTextMap, "width");
    __dsDebuggerMapClear(contractsTextMap);
}

if (situationsText != "N/A")
{
    scr_colorTextCreate(situationsTextMap, situationsText, 16777215, _maxWidth, textScale);
    _situationsWidth = ds_map_find_value(situationsTextMap, "width");
    __dsDebuggerMapClear(situationsTextMap);
}

if (description != "N/A")
{
    scr_colorTextCreate(descriptionTextMap, description, descriptionColor, _maxWidth, textScale);
    _descriptionWidth = ds_map_find_value(descriptionTextMap, "width");
    __dsDebuggerMapClear(descriptionTextMap);
}

if (cartPathTextDataArray != -1)
    _cartPathTextDataWidth = array_get(scr_hoversCartPathTextDataGetSize(cartPathTextDataArray, _maxWidth, fontDmgHeight, spaceHeight, textScale, surfaceScale), 0);

contentWidth = max(_titleWidth, _contractsWidth, _situationsWidth, _descriptionWidth, _cartPathTextDataWidth);
titleHeight = scr_stringGetHeight(title, global.f_dmg, textScale);

if (contractsText == "N/A")
{
    __dsDebuggerMapClear(contractsTextMap);
    contractsHeight = 0;
}
else
{
    scr_colorTextCreate(contractsTextMap, contractsText, 16777215, contentWidth, textScale);
    contractsHeight = ds_map_find_value(contractsTextMap, "height");
}

if (situationsText == "N/A")
{
    __dsDebuggerMapClear(situationsTextMap);
    situationsHeight = 0;
}
else
{
    scr_colorTextCreate(situationsTextMap, situationsText, 16777215, contentWidth, textScale);
    situationsHeight = ds_map_find_value(situationsTextMap, "height");
    
    if (contractsHeight > 0)
        contractsHeight += spaceHeight;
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
}

if (is_array(resourcesArray))
{
    resourcesText = ds_map_find_value(global.location_titles, "Resource") + scr_actionsLogGetSymbol("colon") + scr_actionsLogGetSpace();
    resourcesTextWidth = scr_stringGetWidth(resourcesText, global.f_dmg, textScale);
    resourcesHeight = scr_stringGetHeight(resourcesText, global.f_dmg, textScale);
    
    if (descriptionHeight > 0)
        descriptionHeight += spaceHeight;
}
else
{
    resourcesText = "N/A";
    resourcesTextWidth = 0;
    resourcesHeight = 0;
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

if (contractsHeight || situationsHeight)
    _linesHeight += lineHeight;

if (descriptionHeight || resourcesHeight)
    _linesHeight += lineHeight;

contentHeight = titleHeight + contractsHeight + situationsHeight + descriptionHeight + resourcesHeight + cartPathTextDataHeight + _linesHeight;
