event_inherited();
var _offsetY = 0;
scr_colorTextDraw(descriptionTextMap, contentX, contentY);
_offsetY += descriptionHeight;
var _bodypartsArrayLength = array_length(bodypartsArray);

for (var _i = 0; _i < _bodypartsArrayLength; _i += 2)
{
    scr_drawText(contentX, contentY + _offsetY, bodypartsArray[_i], 16777215, 0, 0, global.f_dmg, textScale);
    scr_drawText(contentX + contentWidth, contentY + _offsetY, bodypartsArray[_i + 1], 16777215, 2, 0, global.f_dmg, textScale);
    _offsetY += fontDmgHeight;
}
