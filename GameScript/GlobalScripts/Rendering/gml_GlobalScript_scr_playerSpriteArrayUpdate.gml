function scr_playerSpriteArrayUpdate(arg0, arg1, arg2, arg3 = 0, arg4 = 0, arg5 = 0, arg6 = 0, arg7 = 0, arg8 = 0, arg9 = -4, arg10 = 0, arg11 = -4)
{
    var _spritePartArray = global.playerSpritePartsArray[arg0];
    
    if (_spritePartArray[14] || _spritePartArray[0] != arg1 || _spritePartArray[1] != arg2 || _spritePartArray[2] != arg3 || _spritePartArray[3] != arg4 || _spritePartArray[4] != arg5 || _spritePartArray[5] != arg6 || _spritePartArray[6] != arg7 || _spritePartArray[7] != arg8 || _spritePartArray[9] != arg9 || _spritePartArray[10] != arg10 || _spritePartArray[11] != arg11)
    {
        _spritePartArray[0] = arg1;
        _spritePartArray[1] = arg2;
        _spritePartArray[2] = arg3;
        _spritePartArray[3] = arg4;
        _spritePartArray[4] = arg5;
        _spritePartArray[5] = arg6;
        _spritePartArray[6] = arg7;
        _spritePartArray[7] = arg8;
        _spritePartArray[9] = arg9;
        _spritePartArray[10] = arg10;
        _spritePartArray[11] = arg11;
        _spritePartArray[13] = true;
        _spritePartArray[14] = false;
        global.playerSpritePartsArray[arg0] = _spritePartArray;
        global.playerSpriteUpdate = true;
    }
    else
    {
        _spritePartArray[13] = false;
        _spritePartArray[14] = false;
        global.playerSpritePartsArray[arg0] = _spritePartArray;
    }
}
