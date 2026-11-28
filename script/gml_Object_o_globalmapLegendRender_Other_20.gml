event_inherited();

for (var _i = 0; _i < partsDataArrayLength; _i += 2)
{
    var _sprite = partsDataArray[_i];
    var _spriteWidth = sprite_get_width(_sprite);
    var _spriteHeight = sprite_get_height(_sprite);
    markWidth = max(markWidth, _spriteWidth);
    markHeight = max(markHeight, _spriteHeight);
}

var _markWidth = markWidth * surfaceScale;
var _markHeight = markHeight * surfaceScale;
var _spaceWidth = spaceWidth * surfaceScale;
var _spaceHeight = spaceHeight * surfaceScale;

for (var _i = 0; _i < partsDataArrayLength; _i += 2)
{
    var _textWidth = scr_stringGetWidth(partsDataArray[_i + 1], global.f_dmg, textScale);
    contentWidth = max(contentWidth, _markWidth + _spaceWidth + _textWidth);
}

contentHeight = ((partsDataArrayLength / 2) * (_markHeight + _spaceHeight)) - _spaceHeight;
