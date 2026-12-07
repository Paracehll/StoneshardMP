event_inherited();
var _offsetY = 0;

if (historyHeight)
{
    var _historyColorTextListSize = ds_list_size(historyColorTextList);
    var _speakerPrev = -4;
    
    for (var _i = 0; _i < _historyColorTextListSize; _i++)
    {
        var _textMap = ds_list_find_value(historyColorTextList, _i);
        var _textWidth = ds_map_find_value(_textMap, "width");
        var _textHeight = ds_map_find_value(_textMap, "height");
        var _speaker = ds_list_find_value(historySpeakerList, _i);
        var _speakerName = _speaker[0];
        var _speakerColor = _speaker[1];
        var _x = contentX;
        var _y = contentY + _offsetY;
        
        if (scr_isInBounds(_x, _y, _textWidth, _textHeight, 0, 0, surfaceWidth, surfaceHeight))
        {
            if (_speakerPrev != _speakerName)
                scr_drawTextExt(_x, _y, _speakerName, _speakerColor, historyNameWidth, 0, 0, global.f_dmg, textScale);
            
            scr_colorTextDraw(_textMap, _x + historyNameWidth + historySpaceX, _y);
            _speakerPrev = _speakerName;
        }
        
        _offsetY += (_textHeight + historySpaceY);
    }
}

draw_sprite_ext(s_portret_frame, 0, contentX, contentY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
draw_sprite_ext(firstSpeakerAvatar, 0, contentX + (2 * surfaceScale), contentY + (2 * surfaceScale) + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
scr_colorTextCreate(speakerTextMap, speakerPlainText, make_colour_rgb(149, 121, 106), speakerTextWidth, textScale);
scr_drawText(contentX + portraitWidth + (speakerSpaceX / 2), contentY + _offsetY, firstSpeakerName, firstSpeakerNameColor, 0, 0, global.f_dmg, textScale);
scr_colorTextDraw(speakerTextMap, contentX + portraitWidth + speakerSpaceX, contentY + _offsetY + fontDmgHeight + speakerSpaceY, 0, 0, 0, 1);
_offsetY += firstSpeakerHeight;

if (secondSpeakerHeight)
{
    draw_sprite_ext(s_portret_frame, 0, contentX + speakerSpaceX, contentY + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    draw_sprite_ext(secondSpeakerAvatar, 0, contentX + speakerSpaceX + (2 * surfaceScale), contentY + (2 * surfaceScale) + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    _offsetY += secondSpeakerHeight;
}
