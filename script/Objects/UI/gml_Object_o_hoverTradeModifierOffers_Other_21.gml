event_inherited();
var _offsetY = 0;

if (aboutTitleHeight)
{
    scr_drawText(contentX, contentY, aboutTitle, 16777215, 0, 0, global.f_dmg, textScale);
    _offsetY += aboutTitleHeight;
}

if (aboutTitleHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (categoriesTextHeight)
{
    scr_colorTextDraw(categoriesTextMap, contentX, contentY + _offsetY);
    _offsetY += categoriesTextHeight;
}

if (tiersTextHeight)
{
    scr_drawText(contentX, contentY + _offsetY, tiersTextLeft, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, textScale);
    scr_drawText(contentX + contentWidth, contentY + _offsetY, tiersTextRight, 16777215, 2, 0, global.f_dmg, textScale);
    _offsetY += tiersTextHeight;
}

if (restockTextHeight)
{
    scr_drawText(contentX, contentY + _offsetY, restockTextLeft, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, textScale);
    scr_drawText(contentX + contentWidth, contentY + _offsetY, restockTextRight, 16777215, 2, 0, global.f_dmg, textScale);
    _offsetY += restockTextHeight;
}

if (repairTitleHeight)
{
    scr_drawText(contentX, contentY + _offsetY, repairTitle, 16777215, 0, 0, global.f_dmg, textScale);
    _offsetY += repairTitleHeight;
}

if (repairTitleHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (repairMaterialTextHeight)
{
    scr_colorTextDraw(repairMaterialTextMap, contentX, contentY + _offsetY);
    _offsetY += repairMaterialTextHeight;
}

if (repairPriceTextHeight)
{
    scr_drawText(contentX, contentY + _offsetY, repairPriceTextLeft, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, textScale);
    scr_drawText(contentX + contentWidth, contentY + _offsetY, repairPriceTextRight, 16777215, 2, 0, global.f_dmg, textScale);
    _offsetY += repairPriceTextHeight;
}
