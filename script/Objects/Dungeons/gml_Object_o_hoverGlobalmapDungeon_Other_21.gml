event_inherited();
var _offsetY = 0;
scr_drawText(contentX, contentY, title, 16777215, 0, 0, global.f_dmg, textScale);

if (dangerWidth > 0)
    scr_dungeonDangerDraw((contentX + contentWidth) - dangerWidth, contentY + (titleHeight / 2), dangerLevel, 2, surfaceScale);

_offsetY += titleHeight;

if (modificationsHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (modificationsHeight)
{
    scr_colorTextDraw(modificationsTextMap, contentX, contentY + _offsetY);
    _offsetY += modificationsHeight;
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
