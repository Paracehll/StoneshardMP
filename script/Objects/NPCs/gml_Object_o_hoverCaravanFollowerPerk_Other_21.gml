event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX, contentY, title, 16777215, contentWidth, 0, 0, global.f_digits, textScale);
_offsetY += titleHeight;

if (typeHeight > 0)
{
    scr_drawTextExt(contentX, contentY + _offsetY, type, typeColor, contentWidth, 0, 0, global.f_dmg, textScale);
    _offsetY += typeHeight;
}

if (modifiersHeight > 0 || effectsHeight > 0)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (modifiersHeight > 0)
{
    for (var _i = 0; _i < modifiersArrayLength; _i += 2)
    {
        var _modifierKey = modifiersArray[_i];
        var _modifierValue = scr_hoversGetAttributeValue(_modifierKey, modifiersArray[_i + 1]);
        var _modifierName = scr_hoversGetAttributeName(_modifierKey, global.caravan_modifiers);
        var _modifierValueString = scr_hoversGetAttributeString(_modifierKey, _modifierValue);
        var _modifierColor = scr_hoversGetAttributeColor(_modifierKey, _modifierValue, make_colour_rgb(114, 222, 142), make_colour_rgb(158, 27, 49), 16777215);
        scr_drawTextExt(contentX, contentY + _offsetY, _modifierName, 16777215, contentWidth, 0, 0, global.f_dmg, textScale);
        scr_drawTextExt(contentX + contentWidth, contentY + _offsetY, _modifierValueString, _modifierColor, contentWidth, 2, 0, global.f_dmg, textScale);
        _offsetY += fontDmgHeight;
    }
}

if (effectsHeight > 0)
{
    if (modifiersHeight > 0)
        _offsetY += spaceHeight;
    
    scr_colorTextDraw(effectsTextMap, contentX, contentY + _offsetY);
    _offsetY += effectsHeight;
}

if (openTextHeight > 0)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (openTextHeight > 0)
{
    scr_colorTextDraw(openTextMap, contentX, contentY + _offsetY);
    _offsetY += openTextHeight;
}
