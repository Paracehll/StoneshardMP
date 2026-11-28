event_inherited();
var _offsetY = 0;

if (factionIcon != -1)
    draw_sprite_ext(factionIcon, 0, contentX, contentY + (titleHeight / 2), surfaceScale, surfaceScale, 0, c_white, 1);

scr_drawText(contentX + factionIconWidth, contentY, title, 16777215, 0, 0, global.f_dmg, textScale);

if (repTierName != "N/A")
    scr_drawText(contentX + contentWidth, contentY, repTierName, repTierColor, 2, 0, global.f_dmg, textScale);

_offsetY += titleHeight;

if (contractsHeight || situationsHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (contractsHeight)
{
    scr_colorTextDraw(contractsTextMap, contentX, contentY + _offsetY);
    _offsetY += contractsHeight;
}

if (situationsHeight)
{
    scr_colorTextDraw(situationsTextMap, contentX, contentY + _offsetY);
    _offsetY += situationsHeight;
}

if (descriptionHeight || resourcesHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (descriptionHeight)
{
    scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
    _offsetY += descriptionHeight;
}

if (resourcesHeight)
{
    scr_drawText(contentX, contentY + _offsetY, resourcesText, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, textScale);
    var _resourcesArrayLength = array_length(resourcesArray);
    var _resourcesOffsetX = 0;
    
    for (var _i = 0; _i < _resourcesArrayLength; _i++)
    {
        var _resourceSprite = resourcesArray[_i];
        var _resourceSpriteWidth = sprite_get_width(_resourceSprite) * surfaceScale;
        draw_sprite_ext(resourcesArray[_i], 0, contentX + resourcesTextWidth + _resourcesOffsetX, contentY + (resourcesHeight / 2) + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
        _resourcesOffsetX += (_resourceSpriteWidth + (3 * surfaceScale));
    }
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
