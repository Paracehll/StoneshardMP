event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX, contentY, title, 16777215, contentWidth, 0, 0, global.f_dmg, textScale);
_offsetY += titleHeight;

if (descriptionHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (descriptionHeight)
    scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);

if (cartPathTextDataHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (cartPathTextDataHeight)
{
    scr_hoversCartPathTextDataDraw(cartPathTextDataArray, contentX, contentY + _offsetY, contentWidth, fontDmgHeight, spaceHeight, textScale, surfaceScale);
    _offsetY += cartPathTextDataHeight;
}
