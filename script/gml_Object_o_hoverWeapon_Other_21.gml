event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX + (contentWidth / 2), contentY + _offsetY, title, titleColor, titleWidth, 1, 0, global.f_digits, textScale);
_offsetY += titleHeight;

if (typeHeight)
{
    scr_drawText(contentX + (contentWidth / 2), contentY + _offsetY, type, make_colour_rgb(157, 154, 154), 1, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
}

scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (damageAttributesHeight)
{
    with (owner)
        scr_hoversDrawDamageAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.damageAttributesArray, other.textScale);
    
    _offsetY += damageAttributesHeight;
}

if (damageAttributesHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (attributesHeight)
{
    with (owner)
    {
        if (global.gearComp == 1)
            scr_hoversDrawWeaponAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.textScale, other.attributesArrayCOMP, (other.comp == -4) ? id : other.comp);
        else
            scr_hoversDrawWeaponAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.textScale);
    }
    
    _offsetY += attributesHeight;
}

if (cursedAttributesHeight)
{
    scr_drawTextExt(contentX + (contentWidth / 2), contentY + _offsetY, cursedName, make_color_rgb(130, 72, 88), contentWidth, 1, 0, global.f_dmg, textScale);
    _offsetY += cursedNameHeight;
    
    with (owner)
        scr_hoversDrawCursedAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.cursedAttributesArray, other.textScale);
    
    _offsetY += cursedAttributesHeight;
}

if (enchantedAttributesHeight)
{
    with (owner)
        scr_hoversDrawWeaponEnchantedAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.enchantedAttributesArray, other.textScale);
    
    _offsetY += enchantedAttributesHeight;
}

if (middleHeight)
{
    scr_colorTextDraw(middleTextMap, contentX, contentY + _offsetY);
    _offsetY += middleHeight;
}

if (materialHeight)
{
    scr_draw_text_doublecolor(contentX, contentY + _offsetY, materialLeft, materialRight, make_colour_rgb(157, 154, 154), materialColor, 0, 0, textScale);
    _offsetY += materialHeight;
}

if (durabilityHeight)
{
    scr_draw_text_doublecolor(contentX, contentY + _offsetY, durabilityLeft, durabilityRight, make_colour_rgb(157, 154, 154), durabilityColor, 0, 0, textScale);
    _offsetY += durabilityHeight;
}

if (stolenHeight)
{
    scr_drawText(contentX, contentY + _offsetY, stolen, make_colour_rgb(225, 45, 31), 0, 0, global.f_dmg, textScale);
    _offsetY += stolenHeight;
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
