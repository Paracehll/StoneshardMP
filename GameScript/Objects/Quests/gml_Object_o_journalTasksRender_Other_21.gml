var _space = scr_actionsLogGetSpace();
var _offsetY = 0;
scr_drawTextExt(contentX + (contentWidth / 2), contentY + _offsetY, title, 16777215, contentWidth, 1, 0, global.f_digits, textScale);
_offsetY += titleHeight;

if (infoHeight)
{
    var _dangerSizeArray = scr_dungeonDangerGetSize(dangerLevel, 2, surfaceScale);
    scr_drawText(contentX, contentY + _offsetY, string(days) + _space + scr_pluralFormChoose(days, ds_list_find_value(global.other_hover, 53)), make_colour_rgb(114, 222, 142), 0, 0, global.f_dmg, textScale);
    scr_dungeonDangerDraw((contentX + contentWidth) - _dangerSizeArray[0], contentY + _offsetY + (infoHeight / 2), dangerLevel, 2, surfaceScale);
    _offsetY += infoHeight;
}

scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;

if (descriptionHeight)
{
    scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
    _offsetY += descriptionHeight;
}

var _targetsListSize = ds_list_size(targetsList);
var _i = _targetsListSize - 1;

while (_i >= 0)
{
    var _target = ds_list_find_value(targetsList, _i);
    var _targetName = _target[0];
    var _targetProgress = _target[1];
    var _targetProgressMax = _target[2];
    
    if (_targetProgress == -1)
    {
    }
    else
    {
        if (_targetProgress >= _targetProgressMax)
            scr_journalDrawListPart(contentX + listOffsetX, contentY + _offsetY, _targetName, surfaceScale, 6893, make_color_rgb(74, 72, 86), make_color_rgb(74, 72, 86), 6896);
        else if (active && _targetProgress != -2)
            scr_journalDrawListPart(contentX + listOffsetX, contentY + _offsetY, _targetName, surfaceScale, 6893);
        else
            scr_journalDrawListPart(contentX + listOffsetX, contentY + _offsetY, _targetName, surfaceScale, 6893, make_colour_rgb(80, 80, 87), make_colour_rgb(80, 80, 87), 6898);
        
        _offsetY += fontDmgHeight;
    }
    
    _i--;
}

_offsetY += spaceHeight;

if (rewardsHeight)
{
    scr_drawText(contentX, contentY + _offsetY, ds_list_find_value(global.journal_text, 10), 16777215, 0, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
    scr_journalDrawListPart(contentX + listOffsetX, contentY + _offsetY, string(rewards) + _space + scr_pluralFormChoose(rewards, ds_list_find_value(global.other_hover, 56)), surfaceScale, 6895);
}
