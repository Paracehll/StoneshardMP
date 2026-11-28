event_inherited();
var _offsetY = 0;
scr_drawText(contentX, contentY, title, 16777215, 0, 0, global.f_digits, textScale);

if (titleKDHeight)
    scr_colorTextDraw(titleKDTextMap, contentX + contentWidth, contentY, 2, 2);

_offsetY += titleHeight;
scr_drawText(contentX, contentY + _offsetY, type, typeColor, 0, 0, global.f_dmg, textScale);
var _offset = contentWidth;

if (typeKDHeight)
{
    scr_colorTextDraw(typeKDTextMap, contentX + _offset, contentY + _offsetY, 2, 2);
    _offset -= (ds_map_find_value(typeKDTextMap, "width") + (5 * surfaceScale));
}

if (typeManaHeight)
    scr_colorTextDraw(typeManaTextMap, contentX + _offset, contentY + _offsetY, 2, 2);

_offsetY += typeHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (attributesHeight)
{
    with (owner)
        scr_hoversDrawSkillAttributes(other.contentX, other.contentY + _offsetY, other.contentWidth, other.fontDmgHeight, other.attributesArray, other.textScale);
    
    _offsetY += attributesHeight;
}

if (connectedAttributesHeight)
{
    scr_colorTextDraw(connectedAttributesTextMap, contentX, contentY + _offsetY);
    _offsetY += connectedAttributesHeight;
}

if (useConditionHeight)
{
    scr_drawTextExt(contentX, contentY + _offsetY, useCondition, make_colour_rgb(113, 114, 94), contentWidth, 0, 0, global.f_dmg, textScale);
    _offsetY += useConditionHeight;
}

if (attributesHeight || connectedAttributesHeight || useConditionHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
_offsetY += descriptionHeight;

if (unlockConditionHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (unlockConditionHeight)
    scr_colorTextDraw(unlockConditionTextMap, contentX, contentY + _offsetY);
