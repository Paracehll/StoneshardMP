event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX, contentY, title, 16777215, titleWidth, 0, 0, global.f_digits, textScale);

if (durationTextHeight > 0)
    scr_drawText(contentX + contentWidth, contentY, durationText, 16777215, 2, 0, global.f_digits, textScale);

_offsetY += titleHeight;
scr_drawText(contentX, contentY + _offsetY, type, typeColor, 0, 0, global.f_dmg, textScale);
_offsetY += fontDmgHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (attributesHeight)
{
    scr_hoversDrawBuffAttributes(contentX, contentY + _offsetY, contentWidth, fontDmgHeight, spaceHeight, attributesArray, textScale);
    _offsetY += attributesHeight;
}

if (middleTextHeight)
{
    scr_colorTextDraw(middleTextMap, contentX, contentY + _offsetY);
    _offsetY += middleTextHeight;
}

if (descriptionTextHeight && (attributesHeight || middleTextHeight))
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (descriptionTextHeight)
    scr_drawTextExt(contentX, contentY + _offsetY, descriptionText, make_colour_rgb(149, 121, 106), contentWidth, 0, 0, global.f_dmg, textScale);
