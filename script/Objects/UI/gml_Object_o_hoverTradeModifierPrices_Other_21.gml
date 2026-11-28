event_inherited();
var _offsetY = 0;

if (fluctuationsTitleHeight)
{
    scr_drawText(contentX, contentY + _offsetY, fluctuationsTitle, 16777215, 0, 0, global.f_dmg, textScale, 1);
    _offsetY += fluctuationsTitleHeight;
}

if (fluctuationsTitleHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (fluctuationsAttributesHeight)
{
    scr_hoversDrawTradeAttributes(contentX, contentY + _offsetY, contentWidth, fontDmgHeight, fluctuationsAttributesDataList, textScale);
    _offsetY += fluctuationsAttributesHeight;
}

if (sellingTitleHeight)
{
    scr_drawText(contentX, contentY + _offsetY, sellingTitle, 16777215, 0, 0, global.f_dmg, textScale, 1);
    _offsetY += sellingTitleHeight;
}

if (sellingTitleHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (sellingAttributesHeight)
{
    scr_hoversDrawTradeAttributes(contentX, contentY + _offsetY, contentWidth, fontDmgHeight, sellingAttributesDataList, textScale);
    _offsetY += sellingAttributesHeight;
}

if (buyingTitleHeight)
{
    scr_drawText(contentX, contentY + _offsetY, buyingTitle, 16777215, 0, 0, global.f_dmg, textScale, 1);
    _offsetY += buyingTitleHeight;
}

if (buyingTitleHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (buyingAttributesHeight)
{
    scr_hoversDrawTradeAttributes(contentX, contentY + _offsetY, contentWidth, fontDmgHeight, buyingAttributesDataList, textScale);
    _offsetY += buyingAttributesHeight;
}
