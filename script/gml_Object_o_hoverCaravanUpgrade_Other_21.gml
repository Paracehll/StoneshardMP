event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX, contentY, title, 16777215, contentWidth, 0, 0, global.f_digits, textScale);
_offsetY += titleHeight;
scr_drawTextExt(contentX, contentY + _offsetY, type, typeColor, contentWidth, 0, 0, global.f_dmg, textScale);
_offsetY += typeHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_colorTextDraw(effectsTextMap, contentX, contentY + _offsetY);
_offsetY += effectsHeight;

if (itemsHeight || requiredUpgradesHeight)
{
    scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
    _offsetY += lineHeight;
}

if (itemsHeight)
{
    for (var _i = 0; _i < itemsTextArrayLength; _i += 2)
    {
        var _itemName = itemsTextArray[_i];
        var _itemsExist = itemsTextArray[_i + 1];
        
        if (_itemsExist)
        {
            draw_sprite_ext(s_journal_target_icon, 0, contentX, contentY + _offsetY + itemIconOffsetY, surfaceScale, surfaceScale, 0, make_colour_rgb(157, 154, 154), 1);
            draw_sprite_ext(s_journal_completed_icon, 0, contentX, contentY + _offsetY + itemIconOffsetY, surfaceScale, surfaceScale, 0, c_white, 1);
            scr_drawText(contentX + itemIconWidth, contentY + _offsetY, _itemName, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, textScale);
        }
        else
        {
            draw_sprite_ext(s_journal_target_icon, 0, contentX, contentY + _offsetY + itemIconOffsetY, surfaceScale, surfaceScale, 0, c_white, 1);
            scr_drawText(contentX + itemIconWidth, contentY + _offsetY, _itemName, 16777215, 0, 0, global.f_dmg, textScale);
        }
        
        _offsetY += fontDmgHeight;
    }
    
    if (requiredUpgradesHeight)
        _offsetY += spaceHeight;
}

if (requiredUpgradesHeight)
{
    scr_colorTextDraw(requiredUpgradesTextMap, contentX, contentY + _offsetY);
    _offsetY += requiredUpgradesHeight;
}

scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_drawTextExt(contentX, contentY + _offsetY, description, make_colour_rgb(149, 121, 106), contentWidth, 0, 0, global.f_dmg, textScale);
_offsetY += descriptionHeight;
