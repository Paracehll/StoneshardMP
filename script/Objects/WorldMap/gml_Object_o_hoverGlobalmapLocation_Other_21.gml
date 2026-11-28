event_inherited();
var _offsetY = 0;
scr_drawText(contentX, contentY, title, 16777215, 0, 0, global.f_dmg, textScale);
_offsetY += titleHeight;

if (featuresHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (featuresHeight)
{
    scr_colorTextDraw(featuresTextMap, contentX, contentY + _offsetY);
    _offsetY += featuresHeight;
}

if (descriptionHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (descriptionHeight)
{
    scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
    _offsetY += descriptionHeight;
}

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
