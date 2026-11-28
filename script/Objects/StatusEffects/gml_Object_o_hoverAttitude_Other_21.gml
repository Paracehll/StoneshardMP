event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX + (contentWidth / 2), contentY, title, titleColor, contentWidth, 1, 0, global.f_digits, textScale);
_offsetY += titleHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (attributesHeight)
{
    with (owner)
        scr_hoversDrawAttitudeAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.textScale);
    
    _offsetY += attributesHeight;
}

if (actionsHeight)
{
    scr_drawTextExt(contentX, contentY + _offsetY, actions, make_colour_rgb(158, 27, 49), contentWidth, 0, 0, global.f_dmg, textScale);
    _offsetY += actionsHeight;
}

if (attributesHeight || actionsHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (conditionsHeight)
{
    scr_colorTextDraw(conditionsTextMap, contentX, contentY + _offsetY);
    _offsetY += conditionsHeight;
}

if (conditionsHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
