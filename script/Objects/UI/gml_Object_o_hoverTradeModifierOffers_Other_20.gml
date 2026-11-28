event_inherited();
var _linesHeight = 0;

with (owner)
{
    var _commaEnum = scr_actionsLogGetSymbol("commaEnum");
    var _space = scr_actionsLogGetSpace();
    var _categoriesList = buying_loot_category;
    var _categoriesListSize = ds_list_size(_categoriesList);
    other.categoriesText = ds_map_find_value_ext(global.trade_tooltip, "headerAccepts", "headerAccepts") + "\n";
    
    for (var _i = 0; _i < _categoriesListSize; _i += 2)
    {
        var _categoryKey = ds_list_find_value(_categoriesList, _i);
        var _categoryName = ds_map_find_value_ext(global.consum_type_hover, _categoryKey, _categoryKey);
        
        if (_i == 0)
            _categoryName = scr_stringTransformFirst(_categoryName, true);
        else
            other.categoriesText += (_commaEnum + _space);
        
        other.categoriesText += ("~w~" + _categoryName + "~/~");
    }
    
    if (is_weapon_in_stock)
    {
        var _tierNameMin = ds_list_find_value_ext(global.item_tier, Equipment_Tier_Min, string(Equipment_Tier_Min));
        var _tierNameMax = ds_list_find_value_ext(global.item_tier, Equipment_Tier_Max, string(Equipment_Tier_Max));
        other.tiersTextLeft = ds_map_find_value_ext(global.trade_tooltip, "headerQuality", "headerQuality");
        other.tiersTextRight = "";
        
        if (Equipment_Tier_Min == Equipment_Tier_Max)
            other.tiersTextRight += _tierNameMax;
        else
            other.tiersTextRight += (_tierNameMin + "-" + _tierNameMax);
    }
    else
    {
        other.tiersTextLeft = "N/A";
        other.tiersTextRight = "N/A";
    }
    
    var _restockDays = scr_npc_restock_time_get();
    other.restockTextLeft = ds_map_find_value_ext(global.trade_tooltip, "headerRestockTime", "headerRestockTime");
    other.restockTextRight = "";
    
    if (_restockDays >= 1)
    {
        _restockDays = ceil(_restockDays);
        other.restockTextRight += (string(_restockDays) + _space + scr_pluralFormChoose(_restockDays, ds_list_find_value(global.other_hover, 53)));
    }
    else
    {
        other.restockTextRight += ds_list_find_value_ext(global.other_hover, 86, "N/A");
    }
    
    if (can_repair)
    {
        var _repairMaterialsArray = Material_Spec;
        var _repairMaterialsArrayLength = array_length(_repairMaterialsArray);
        other.repairMaterialText = "~sy~" + ds_map_find_value_ext(global.trade_tooltip, "headerMaterial", "headerMaterial") + "~/~\n";
        
        for (var _i = 0; _i < _repairMaterialsArrayLength; _i++)
        {
            var _repairMaterialKey = string(_repairMaterialsArray[_i]);
            var _repairMaterialName = ds_map_find_value_ext(global.item_material, _repairMaterialKey, _repairMaterialKey);
            
            if (_i == 0)
                _repairMaterialName = scr_stringTransformFirst(_repairMaterialName, true);
            else
                other.repairMaterialText += (_commaEnum + _space);
            
            other.repairMaterialText += ("~w~" + _repairMaterialName + "~/~");
        }
        
        other.repairPriceTextLeft = ds_map_find_value_ext(global.trade_tooltip, "headerRepairPrices", "headerRepairPrices");
        other.repairPriceTextRight = scr_hoversGetAttributeValueString("Repair_Prices", Repair_Prices, false);
    }
    else
    {
        other.repairMaterialText = "N/A";
        other.repairPriceTextLeft = "N/A";
        other.repairPriceTextRight = "N/A";
    }
}

if (categoriesText == "N/A")
{
    __dsDebuggerMapClear(categoriesTextMap);
    categoriesTextHeight = 0;
}
else
{
    scr_colorTextCreate(categoriesTextMap, categoriesText, make_colour_rgb(157, 154, 154), minWidth, textScale);
    categoriesTextHeight = ds_map_find_value(categoriesTextMap, "height");
}

if (tiersTextLeft == "N/A" && tiersTextRight == "N/A")
{
    tiersTextHeight = 0;
}
else
{
    tiersTextHeight = fontDmgHeight;
    
    if (categoriesTextHeight)
        categoriesTextHeight += spaceHeight;
}

if (restockTextLeft == "N/A" && restockTextRight == "N/A")
{
    restockTextHeight = 0;
}
else
{
    restockTextHeight = fontDmgHeight;
    
    if (tiersTextHeight)
        tiersTextHeight += spaceHeight;
    else if (categoriesTextHeight)
        categoriesTextHeight += spaceHeight;
}

if (categoriesTextHeight || tiersTextHeight || restockTextHeight)
{
    aboutTitleHeight = scr_stringGetHeight(aboutTitle, global.f_dmg, textScale);
    _linesHeight += lineHeight;
}
else
{
    aboutTitleHeight = 0;
}

if (repairMaterialText == "N/A")
{
    __dsDebuggerMapClear(repairMaterialTextMap);
    repairMaterialTextHeight = 0;
}
else
{
    scr_colorTextCreate(repairMaterialTextMap, repairMaterialText, make_colour_rgb(157, 154, 154), minWidth, textScale);
    repairMaterialTextHeight = ds_map_find_value(repairMaterialTextMap, "height");
}

if (repairPriceTextLeft == "N/A" && repairPriceTextRight == "N/A")
{
    repairPriceTextHeight = 0;
}
else
{
    repairPriceTextHeight = fontDmgHeight;
    
    if (repairMaterialTextHeight)
        repairMaterialTextHeight += spaceHeight;
}

if (repairMaterialTextHeight || repairPriceTextHeight)
{
    repairTitleHeight = scr_stringGetHeight(repairTitle, global.f_dmg, textScale);
    
    if (restockTextHeight)
        restockTextHeight += (spaceHeight * 2);
    else if (tiersTextHeight)
        tiersTextHeight += (spaceHeight * 2);
    else if (categoriesTextHeight)
        categoriesTextHeight += (spaceHeight * 2);
    
    _linesHeight += lineHeight;
}
else
{
    repairTitleHeight = 0;
}

contentWidth = minWidth;
contentHeight = aboutTitleHeight + categoriesTextHeight + tiersTextHeight + restockTextHeight + repairTitleHeight + repairMaterialTextHeight + repairPriceTextHeight + _linesHeight;
