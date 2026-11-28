function scr_globalmapCloudCreate(arg0, arg1)
{
    var _spriteIndex = -1;
    var _imageNumber = 1;
    var _imageIndex = 0;
    var _imageSpeed = 0;
    
    if (scr_chance_value(30))
    {
        _spriteIndex = 14516;
        _imageNumber = sprite_get_number(_spriteIndex);
        _imageIndex = irandom_range(0, _imageNumber - 1);
        _imageSpeed = 0.3;
    }
    else
    {
        _spriteIndex = choose(8436, 8437, 8440, 8441, 8442, 8443, 11404, 15525, 1867, 288, 15705, 1474);
    }
    
    var _spriteWidth = sprite_get_width(_spriteIndex);
    var _spriteHeight = sprite_get_height(_spriteIndex);
    var _x = (arg0 * global.cloudsCellWidth) + ((global.cloudsCellWidth - _spriteWidth) / 2);
    var _y = (arg1 * global.cloudsCellHeight) + ((global.cloudsCellHeight - _spriteHeight) / 2);
    ds_list_add(global.cloudsList, _x, _y, _spriteWidth, _spriteHeight, _spriteIndex, _imageIndex, _imageSpeed, _imageNumber);
}
