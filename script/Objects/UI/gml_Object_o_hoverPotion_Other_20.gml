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
    other.type = scr_stringTransform(quality);
    other.attributesArray = scr_hoversGetAttributes(attributes_value_map, global.attribute_order_all_without_damage);
    other.attributesDuration = ds_map_find_value_ext(data, "Effects_Duration", 0);
    other.effectsArray = text_effect;
    other.description = gml_Script_detailed_items_process_potion_desc(id, desc);
    other.priceSprite = 7115;
    other.price = price;
    other.tl_price_full = scr_tl_hover_price();
    var tlBest = scr_tl_best_buyer();
    other.tl_best_head = scr_tl_at(tlBest, 0, "");
    other.tl_best_tail = scr_tl_at(tlBest, 1, "");
    other.tl_best_low = scr_tl_at(tlBest, 2, false);
    other.priceColor = 16777215;
}

titleWidth = minWidth - (guiParent.tierDraw ? (30 * surfaceScale) : 0);
title = scr_stringInsertLineBreaks(title, titleWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, titleWidth, global.f_digits, textScale);
typeHeight = (type == "") ? 0 : fontDmgHeight;
_linesHeight += lineHeight;
attributesHeight = 0;
var _attributesArrayLength = array_length(attributesArray);

if (_attributesArrayLength > 0)
{
    for (var _i = 0; _i < _attributesArrayLength; _i++)
        attributesHeight += ((array_length(attributesArray[_i]) / 2) * fontDmgHeight);
    
    attributesHeight += ((array_length(attributesArray) - 1) * spaceHeight);
}

_linesHeight += lineHeight;
effectsHeight = array_height_2d(effectsArray) * fontDmgHeight;
_linesHeight += lineHeight;
descriptionHeight = scr_stringGetHeightExt(description, minWidth, global.f_dmg, textScale);
priceHeight = (price == 0) ? 0 : fontDmgHeight;
contentWidth = minWidth;
contentHeight = titleHeight + typeHeight + attributesHeight + effectsHeight + descriptionHeight + priceHeight + _linesHeight;

if (priceHeight && tl_best_head != "")
{
    tl_best_text = scr_tl_fit_hover(tl_best_head, minWidth, textScale, tl_best_tail);
    contentHeight += fontDmgHeight;
}
