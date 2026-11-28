event_inherited();
tl_price_full = -1;
tl_best_head = "";
tl_best_tail = "";
tl_best_text = "";
tl_best_low = false;
var _linesHeight = lineHeight;

if (instance_exists(owner))
{
    var _bounty_refresh = -1;
    var _show_collection = false;
    
    if (owner.object_index == asset_get_index("o_inv_bounty_shop_contract") || owner.object_index == asset_get_index("o_loot_bounty_shop_contract"))
    {
        _bounty_refresh = asset_get_index("scr_bounty_shop_item_ensure");
        _show_collection = true;
    }
    else if (owner.object_index == asset_get_index("o_inv_bounty_cache") || owner.object_index == asset_get_index("o_loot_bounty_cache"))
    {
        _bounty_refresh = asset_get_index("scr_bounty_cache_item_ensure");
    }
    else if (owner.object_index == asset_get_index("o_inv_bounty_moneybag"))
    {
        _bounty_refresh = asset_get_index("scr_bounty_pouch_item_ensure");
    }
    
    if (_bounty_refresh != -1)
    {
        if (_show_collection)
            script_execute(_bounty_refresh, owner, true);
        else
            script_execute(_bounty_refresh, owner);
    }
    
    gml_Script_scr_bounty_shop_update_special_price(owner);
}

with (owner)
{
    other.title = scr_loot_name(id);
    other.titleColor = scr_loot_color(id);
    other.type = type;
    other.damageAttributesArray = scr_hoversGetAttributesPart(data, global.attribute_order_damage);
    other.attributesArray = scr_hoversGetAttributes(attributes_data, global.attribute_order_all_without_damage);
    other.enchantedAttributesArray = scr_hoversGetEnchantedAttributes();
    other.attributesDuration = ds_map_find_value_ext(data, "Effects_Duration", 0);
    var _middleText = "";
    
    if (mid_text != "")
        _middleText = mid_text;
    
    var _nameKey = string_lower(scr_atr("nameKey", "N/A"));
    var _middleTextCharacter = ds_map_find_value_ext(global.consum_mid, idName + "_" + _nameKey, "N/A");
    
    if (_middleTextCharacter != "N/A")
    {
        var _attributeDataArray = scr_consum_hilda_enchant_assign();
        var _attributeValueString = scr_hoversGetAttributeValueString(_attributeDataArray[0], _attributeDataArray[1], true, true);
        _middleText = string_replace_all(_middleTextCharacter, "/*macro*/", _attributeValueString);
    }
    
    if (scr_caravanPositionGetX() != -1 && scr_caravanPositionGetY() != -1)
    {
        var _upgradesArray = scr_hoversCaravanUpgradesArrayGenerate(id);
        var _upgradesArrayLength = array_length(_upgradesArray);
        var _i = 0;
        
        if (fodder_value != 0)
        {
            _middleText += ((_middleText == "") ? "" : "\n\n");
            _middleText += ds_list_find_value_ext(global.caravan_other_text, 7, "N/A");
        }
        
        if (object_is(object_index, 1348))
        {
            _middleText += ((_middleText == "") ? "" : "\n\n");
            _middleText += ds_list_find_value_ext(global.caravan_other_text, 8, "N/A");
        }
    }
    
    _middleText = gml_Script_detailed_items_process_hover(id, _middleText);
    other.middleText = (_middleText == "") ? "N/A" : _middleText;
    var _canChange = false;
    
    if (instance_is(owner, 4753))
        _canChange = can_change && owner.can_spoil;
    else
        _canChange = can_change;
    
    if (_canChange)
    {
        var _fresh = ds_map_find_value(data, "Fresh");
        
        if (!__is_undefined(_fresh))
        {
            if (instance_is(owner, 2464) && scr_caravanUpgradeIsOpen("Spices"))
                _fresh *= 2;
            
            var _freshValue = ceil(_fresh / 24);
            other.freshLeft = ds_list_find_value(global.other_hover, 52) + scr_actionsLogGetSpace();
            other.freshRight = gml_Script_detailed_items_get_freshness_text(_fresh);
            other.freshColor = (_fresh <= 24) ? make_colour_rgb(158, 27, 49) : 16777215;
        }
    }
    
    if (duration)
    {
        other.chargesLeft = ds_list_find_value(global.weap_param_text, 1) + scr_actionsLogGetSymbol("colon") + scr_actionsLogGetSpace();
        other.chargesRight = string(math_round(ds_map_find_value(data, "Duration"))) + "/" + string(ds_map_find_value(data, "MaxDuration"));
    }
    
    if (draw_charges)
    {
        other.chargesLeft = ds_list_find_value(global.other_hover, 2) + scr_actionsLogGetSpace();
        other.chargesRight = string(charge) + "/" + string(max_charge);
    }
    
    if (scr_inv_atr("HasOwner") == UnknownEnum.Value_2)
    {
        var _townKey = ds_map_find_value_ext(data, "Town", "N/A");
        var _town = ds_map_find_value_ext(global.location_titles, _townKey, "N/A");
        other.stolen = string_replace_all(ds_list_find_value(global.other_hover, 65), "%faction%", _town);
    }
    
    if (base_price != 0 || (object_index == o_inv_exchange_bill && gml_Script_scr_bounty_shop_is_open() && owner == o_trade_inventory.id && price > 0))
    {
        if (repair_cost > 0)
        {
            other.priceSprite = 7118;
            
            if (instance_exists(o_skill_ingenuity))
                other.priceSprite = 3965;
            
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
    }
    
    other.description = desc;
}

titleWidth = minWidth - (guiParent.tierDraw ? (30 * surfaceScale) : 0);
title = scr_stringInsertLineBreaks(title, titleWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, titleWidth, global.f_digits, textScale);

if (type == "arrows")
    type = "";

typeHeight = (type == "") ? 0 : fontDmgHeight;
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
    
    attributesHeight += ((array_length(attributesArray) - 1) * spaceHeight);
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

freshHeight = (freshLeft == "N/A" && freshRight == "N/A") ? 0 : fontDmgHeight;
chargesHeight = (chargesLeft == "N/A" && chargesRight == "N/A") ? 0 : fontDmgHeight;
stolenHeight = (stolen == "N/A") ? 0 : fontDmgHeight;
description = scr_stringInsertLineBreaks(description, minWidth, global.f_dmg, textScale);
descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
priceHeight = (price == 0) ? 0 : fontDmgHeight;

if (attributesHeight)
{
    if (middleHeight || freshHeight || chargesHeight || stolenHeight)
        attributesHeight += spaceHeight;
}

if (middleHeight)
{
    if (freshHeight || chargesHeight || stolenHeight)
        middleHeight += spaceHeight;
}

if (freshHeight)
{
    if (chargesHeight || stolenHeight)
        freshHeight += spaceHeight;
}

if (chargesHeight)
{
    if (stolenHeight)
        chargesHeight += spaceHeight;
}

if (attributesHeight || middleHeight || freshHeight || chargesHeight || stolenHeight)
    _linesHeight += lineHeight;

contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + damageAttributesHeight + attributesHeight + middleHeight + freshHeight + chargesHeight + stolenHeight + descriptionHeight + priceHeight + enchantedAttributesHeight + _linesHeight;

if (priceHeight && tl_best_head != "")
{
    tl_best_text = scr_tl_fit_hover(tl_best_head, minWidth, textScale, tl_best_tail);
    contentHeight += fontDmgHeight;
}

enum UnknownEnum
{
    Value_2 = 2
}
