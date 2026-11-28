var _headerSpace = (contentSpaceX / 2) * surfaceScale;
var _offsetY = 0;

if (tiersNamesHeight)
{
    scr_drawCharacterHeader(_headerSpace, contentY + _offsetY, tiersHeader, contentWidth + (_headerSpace * 2), headerHeight, 1, surfaceScale);
    _offsetY += headerHeight;
    
    for (var _i = 0; _i < tiersNamesArrayLength; _i++)
        scr_drawText(contentX, contentY + _offsetY + (fontDmgHeight * _i), tiersNamesArray[_i], 16777215, 0, 0, global.f_dmg, textScale);
    
    _offsetY += (tiersNamesHeight + spaceHeight);
}

scr_drawCharacterHeader(_headerSpace, contentY + _offsetY, descriptionHeader, contentWidth + (_headerSpace * 2), headerHeight, 1, surfaceScale);
_offsetY += headerHeight;
scr_drawTextExt(contentX, contentY + _offsetY, description, make_colour_rgb(149, 121, 106), contentWidth, 0, 0, global.f_dmg, textScale);
