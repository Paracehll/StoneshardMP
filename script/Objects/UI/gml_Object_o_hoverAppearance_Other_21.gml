event_inherited();
var _offsetY = 0;

if (titleHeight)
{
    scr_drawTextExt(contentX + (contentWidth / 2), contentY, title, 16777215, titleWidth, 1, 0, global.f_digits, textScale);
    _offsetY += titleHeight;
}

if (typeHeight)
{
    scr_drawText(contentX + (contentWidth / 2), contentY + _offsetY, type, make_colour_rgb(157, 154, 154), 1, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
}

if (attributesHeight || middleHeight)
{
    if (titleHeight || typeHeight)
    {
        scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
        _offsetY += lineHeight;
    }
}

if (attributesHeight)
{
    with (owner)
        scr_hoversDrawConsumAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.attributesDuration, other.textScale);
    
    _offsetY += attributesHeight;
}

if (middleHeight)
{
    scr_colorTextDraw(middleTextMap, contentX, contentY + _offsetY);
    _offsetY += middleHeight;
}

if (descriptionHeight)
{
    if (titleHeight || typeHeight || attributesHeight || middleHeight)
    {
        scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
        _offsetY += lineHeight;
    }
}

if (descriptionHeight)
{
    scr_drawTextExt(contentX, contentY + _offsetY, description, make_colour_rgb(149, 121, 106), contentWidth, 0, 0, global.f_dmg, textScale);
    _offsetY += descriptionHeight;
}
