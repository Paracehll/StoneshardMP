event_inherited();
tl_price_full = -1;
tl_best_head = "";
tl_best_tail = "";
tl_best_text = "";
tl_best_low = false;
var _linesHeight = 0;

with (owner)
{
    other.title = scr_loot_name(id);
    other.titleColor = scr_loot_color(id);
    other.type = type_text;
    other.cursedName = cursedName;
    other.cursedDescription = cursedDesc;
    other.cursedAttributesArray = scr_hoversGetCursedAttributes();
    other.enchantedAttributesArray = scr_hoversGetEnchantedAttributes();
    other.damageAttributesArray = scr_hoversGetAttributesPart(data, global.attribute_order_damage, [other.cursedAttributesArray, other.enchantedAttributesArray]);
    other.attributesArray = scr_hoversGetAttributes(data, global.attribute_order_all_without_damage, [other.cursedAttributesArray, other.enchantedAttributesArray]);
    var _attributesArray = other.attributesArray;
    var compID = scr_hoverWeaponGetComparisonID(id);
    var _cursedAttributesArrayCOMP = scr_hoversGetCursedAttributes();
    var _enchantedAttributesArrayCOMP = scr_hoversGetEnchantedAttributes();
    var _attributesArrayCOMP = -4;
    var _comp = -4;
    
    if (other.comped != -4)
    {
        with (other.compingTo)
        {
            sentData = _attributesArray;
            
            with (parent)
                contentRecreate = 1;
        }
        
        with (other.comped)
        {
            with (owner)
                _comp = id;
        }
        
        other.attributesArrayCOMP = other.sentData;
    }
    else if (compID)
    {
        with (compID)
            _comp = id;
        
        other.attributesArrayCOMP = other.sentData;
        
        with (hoverComparisonID)
            contentRender.sentData = _attributesArray;
    }
    
    other.comp = _comp;
    var _middleText = "";
    
    if (mid_text != "")
        _middleText += mid_text;
    
    if (scr_caravanPositionGetX() != -1 && scr_caravanPositionGetY() != -1)
    {
        var _upgradesArray = scr_hoversCaravanUpgradesArrayGenerate(id);
        var _upgradesArrayLength = array_length(_upgradesArray);
        var _i = 0;
    }
    
    _middleText = gml_Script_detailed_items_process_hover(id, _middleText);
    other.middleText = (_middleText == "") ? "N/A" : _middleText;
    var _durability = global.is_devinfo ? scr_inv_atr("Duration") : math_round(scr_inv_atr("Duration"));
    var _durabilityMax = math_round(scr_inv_atr("MaxDuration"));
    other.durabilityLeft = ds_list_find_value(global.weap_param_text, 1) + scr_actionsLogGetSymbol("colon") + scr_actionsLogGetSpace();
    other.durabilityRight = string(_durability) + "/" + string(_durabilityMax);
    other.durabilityColor = (_durability < (_durabilityMax / 2)) ? make_colour_rgb(158, 27, 49) : 16777215;
    
    if (scr_inv_atr("HasOwner") == UnknownEnum.Value_2)
    {
        var _townKey = ds_map_find_value_ext(data, "Town", "N/A");
        var _town = ds_map_find_value_ext(global.location_titles, _townKey, "N/A");
        other.stolen = string_replace_all(ds_list_find_value(global.other_hover, 65), "%faction%", _town);
    }
    
    other.price = 0;
    other.materialLeft = "N/A";
    other.materialRight = "N/A";
    
    if (base_price != 0)
    {
        if (repair_cost > 0)
        {
            other.priceSprite = instance_exists(o_skill_ingenuity) ? 3965 : 7118;
            other.price = repair_cost;
            other.priceColor = scr_hoversGetPriceColor(owner, repair_cost, true);
        }
        else
        {
            other.priceSprite = 7115;
            other.price = price;
            other.tl_price_full = scr_tl_hover_price();
            var tlBest = scr_tl_best_buyer();
            other.tl_best_head = scr_tl_at(tlBest, 0, "");
            other.tl_best_tail = scr_tl_at(tlBest, 1, "");
            other.tl_best_low = scr_tl_at(tlBest, 2, false);
            other.priceColor = scr_hoversGetPriceColor(owner, price, false);
        }
        
        var _canRepair = -1;
        var _material = Material;
        
        with (o_skill_repair_item_master)
        {
            with (master_npc)
                _canRepair = scr_array_get_index(Material_Spec, _material) != -1 || scr_array_get_index(Material_Spec, "all") != -1;
        }
        
        with (o_skill_repair_item)
            _canRepair = material == _material || material == "all";
        
        if (_canRepair != -1)
        {
            other.materialLeft = ds_list_find_value_ext(global.weap_param_text, 4, "Material") + scr_actionsLogGetSymbol("colon") + scr_actionsLogGetSpace();
            other.materialRight = scr_stringTransformFirst(ds_map_find_value_ext(global.item_material, _material, _material), true);
            other.materialColor = _canRepair ? 16777215 : make_colour_rgb(158, 27, 49);
        }
    }
    
    other.description = desc;
}

titleWidth = minWidth - (guiParent.tierDraw ? (30 * surfaceScale) : 0);
title = scr_stringInsertLineBreaks(title, titleWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, titleWidth, global.f_digits, textScale);
typeHeight = (type == "") ? 0 : fontDmgHeight;
_linesHeight += lineHeight;
damageAttributesHeight = 0;
var _damageAttributesArrayLength = array_length(damageAttributesArray);

if (_damageAttributesArrayLength > 0)
{
    damageAttributesHeight = (_damageAttributesArrayLength / 2) * fontDmgHeight;
    _linesHeight += lineHeight;
}

attributesHeight = 0;
var _attributesArrayLength = array_length(attributesArray);

if (_attributesArrayLength > 0)
{
    for (var _i = 0; _i < _attributesArrayLength; _i++)
        attributesHeight += ((array_length(attributesArray[_i]) / 2) * fontDmgHeight);
    
    attributesHeight += (_attributesArrayLength * spaceHeight);
}

cursedNameHeight = 0;
cursedDescriptionHeight = 0;
cursedAttributesHeight = 0;
var _cursedAttributesArrayLength = array_length(cursedAttributesArray);

if (_cursedAttributesArrayLength > 0)
{
    cursedNameHeight = scr_stringGetHeightExt(cursedName, minWidth, global.f_dmg, textScale) + spaceHeight;
    cursedAttributesHeight = ((_cursedAttributesArrayLength / 2) * fontDmgHeight) + spaceHeight;
}

enchantedAttributesHeight = 0;
var _enchantedAttributesArrayLength = array_length(enchantedAttributesArray);

if (_enchantedAttributesArrayLength > 0)
    enchantedAttributesHeight = ((_enchantedAttributesArrayLength / 2) * fontDmgHeight) + spaceHeight;

if (middleText == "N/A")
{
    __dsDebuggerMapClear(middleTextMap);
    middleHeight = 0;
}
else
{
    scr_colorTextCreate(middleTextMap, middleText, make_colour_rgb(157, 154, 154), minWidth, textScale);
    middleHeight = ds_map_find_value(middleTextMap, "height");
}

materialHeight = (materialLeft == "N/A" && materialRight == "N/A") ? 0 : fontDmgHeight;
durabilityHeight = (durabilityLeft == "N/A" && durabilityRight == "N/A") ? 0 : fontDmgHeight;
stolenHeight = (stolen == "N/A") ? 0 : fontDmgHeight;
_linesHeight += lineHeight;
description = scr_stringInsertLineBreaks(description, minWidth, global.f_dmg, textScale);
descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
priceHeight = (price == 0) ? 0 : fontDmgHeight;

if (middleHeight)
{
    if (durabilityHeight || stolenHeight)
        middleHeight += spaceHeight;
}

if (stolenHeight)
    durabilityHeight += spaceHeight;

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + damageAttributesHeight + attributesHeight + cursedNameHeight + cursedAttributesHeight + cursedDescriptionHeight + enchantedAttributesHeight + middleHeight + materialHeight + durabilityHeight + stolenHeight + descriptionHeight + priceHeight + _linesHeight;

if (priceHeight && tl_best_head != "")
{
    tl_best_text = scr_tl_fit_hover(tl_best_head, minWidth, textScale, tl_best_tail);
    contentHeight += fontDmgHeight;
}

enum UnknownEnum
{
    Value_2 = 2
}
