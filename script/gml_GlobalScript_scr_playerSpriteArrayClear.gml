function scr_playerSpriteArrayClear(arg0)
{
    var _spritePartArray = global.playerSpritePartsArray[arg0];
    _spritePartArray[14] = true;
    global.playerSpritePartsArray[arg0] = _spritePartArray;
}
