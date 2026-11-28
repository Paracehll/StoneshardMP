event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX + (contentWidth / 2), contentY, title, 16777215, contentWidth, 1, 0, global.f_digits, textScale);
_offsetY += titleHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight);
_offsetY += lineHeight;
var _listSize = ds_list_size(global.rep_sources_pos);

for (var _i = 1; _i < _listSize; _i++)
{
    scr_drawText(contentX, contentY + _offsetY, " + " + ds_list_find_value(global.rep_sources_pos, _i), make_colour_rgb(114, 222, 142), 0, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
}

_offsetY += spaceHeight;
_listSize = ds_list_size(global.rep_sources_neg);

for (var _i = 1; _i < _listSize; _i++)
{
    scr_drawText(contentX, contentY + _offsetY, " - " + ds_list_find_value(global.rep_sources_neg, _i), make_colour_rgb(197, 92, 92), 0, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
}
