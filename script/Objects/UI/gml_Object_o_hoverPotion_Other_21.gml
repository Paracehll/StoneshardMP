event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX + (contentWidth / 2), contentY, title, titleColor, titleWidth, 1, 0, global.f_digits, textScale);
_offsetY += titleHeight;

if (typeHeight)
{
    scr_drawText(contentX + (contentWidth / 2), contentY + _offsetY, type, make_colour_rgb(157, 154, 154), 1, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
}

scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (attributesHeight)
{
    with (owner)
        scr_hoversDrawConsumAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.attributesDuration, other.textScale);
    
    _offsetY += attributesHeight;
}

scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (effectsHeight)
{
    with (owner)
        scr_hoversDrawPotionEffects(other.contentX, other.contentY + _offsetY, other.fontDmgHeight, other.effectsArray, other.textScale);
    
    _offsetY += effectsHeight;
}

scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_drawTextExt(contentX, contentY + _offsetY, description, make_colour_rgb(149, 121, 106), contentWidth, 0, 0, global.f_dmg, textScale);
_offsetY += descriptionHeight;

if (priceHeight)
    scr_hoversDrawPrice(contentX + contentWidth, contentY + _offsetY, priceSprite, price, priceColor, surfaceScale, textScale);

if (priceHeight && priceSprite == 7115 && variable_instance_exists(id, "tl_price_full") && tl_price_full > 0 && tl_price_full != price)
{
    var tlPriceW = scr_stringGetWidth(string(price), global.f_dmg, textScale) + (5 * textScale) + (sprite_get_width(priceSprite) * surfaceScale);
    scr_drawText((contentX + contentWidth) - tlPriceW - (4 * textScale), contentY + _offsetY, "(" + string(tl_price_full) + ")", make_colour_rgb(149, 121, 106), 2, 0, global.f_dmg, textScale);
}

if (priceHeight && variable_instance_exists(id, "tl_best_text") && tl_best_text != "")
    scr_drawText(contentX, contentY + _offsetY + priceHeight, tl_best_text, tl_best_low ? make_colour_rgb(158, 27, 49) : make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, textScale);
