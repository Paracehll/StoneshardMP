event_inherited();
var _markWidth = markWidth * surfaceScale;
var _markHeight = markHeight * surfaceScale;
var _markWidthHalf = _markWidth / 2;
var _markHeightHalf = _markHeight / 2;
var _spaceWidth = spaceWidth * surfaceScale;
var _spaceHeight = spaceHeight * surfaceScale;
var _spriteOffsetX = _markWidthHalf;
var _spriteOffsetY = _markHeightHalf;
var _textOffsetX = _markWidth + _spaceWidth + ((contentWidth - _markWidth - _spaceWidth) / 2);
var _textOffsetY = _markHeightHalf;
scr_globalmapDrawBoard(0, 0, width, height, surfaceScale);

for (var _i = 0; _i < partsDataArrayLength; _i += 2)
{
    var _sprite = partsDataArray[_i];
    var _text = partsDataArray[_i + 1];
    var _x = contentX;
    var _y = contentY + ((_i / 2) * (_markHeight + _spaceHeight));
    draw_sprite_ext(_sprite, 0, _x + _spriteOffsetX, _y + _spriteOffsetY, surfaceScale, surfaceScale, 0, c_white, 1);
    scr_drawText(_x + _textOffsetX, _y + _textOffsetY, _text, 16777215, 1, 1, global.f_dmg, textScale);
}
