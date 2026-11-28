print_set_style(UnknownEnum.Value_38591321);
print("[SPRITES CUSTOM ORIGINS] Starting searching for origin sprites...");
print_reset_style();
var _spriteIndex = 0;
var _newLine = "\r\n";
var _tab = "\t";
var _codeString = "";

while (sprite_exists(_spriteIndex))
{
    var _spriteName = sprite_get_name(_spriteIndex);
    
    if (string_ends_with(_spriteName, "_origin"))
    {
        var _spriteWidth = sprite_get_width(_spriteIndex);
        var _spriteHeight = sprite_get_height(_spriteIndex);
        var _spriteOffsetX = sprite_get_xoffset(_spriteIndex);
        var _spriteOffsetY = sprite_get_yoffset(_spriteIndex);
        var _spriteImageNumber = sprite_get_number(_spriteIndex);
        var _surfaceWidth = _spriteWidth * _spriteImageNumber;
        var _surfaceHeight = _spriteHeight;
        var _spriteOriginsArrayString = "";
        var _surface = -1;
        var _surfaceBuffer = -1;
        _surface = surface_create(_surfaceWidth, _surfaceHeight);
        surface_set_target(_surface);
        draw_clear_alpha(c_black, 0);
        gpu_set_blendmode_ext(bm_one, bm_zero);
        
        for (var _spriteImageIndex = 0; _spriteImageIndex < _spriteImageNumber; _spriteImageIndex++)
            draw_sprite_ext(_spriteIndex, _spriteImageIndex, (_spriteWidth * _spriteImageIndex) + _spriteOffsetX, _spriteOffsetY, 1, 1, 0, c_white, 1);
        
        __gpu_set_blendmode(0);
        __surface_reset_target();
        _surfaceBuffer = scr_bufferSurfaceCreate(_surface);
        var _surfaceBufferOffsetX = 0;
        var _surfaceBufferOffsetY = 0;
        
        for (var _spriteImageIndex = 0; _spriteImageIndex < _spriteImageNumber; _spriteImageIndex++)
        {
            _surfaceBufferOffsetX = _spriteImageIndex * _spriteWidth;
            _surfaceBufferOffsetY = 0;
            var _pivotX = 0;
            var _pivotY = 0;
            
            for (var _x = 0; _x < _spriteWidth; _x++)
            {
                for (var _y = 0; _y < _spriteHeight; _y++)
                {
                    var _pixelRGBA = scr_bufferSurfaceGetRGBA(_surfaceBuffer, _x + _surfaceBufferOffsetX, _y + _surfaceBufferOffsetY, _surfaceWidth, _surfaceHeight);
                    
                    if (_pixelRGBA[3] > 0)
                    {
                        _pivotX = _x - _spriteOffsetX;
                        _pivotY = _y - _spriteOffsetY;
                    }
                }
            }
            
            _spriteOriginsArrayString += ((_spriteOriginsArrayString == "") ? "[ " : ", ");
            _spriteOriginsArrayString += ("[" + string(_pivotX) + ", " + string(_pivotY) + "]");
        }
        
        _spriteOriginsArrayString += " ]";
        _spriteName = string_copy(_spriteName, 1, string_last_pos("_origin", _spriteName) - 1);
        _codeString += ((_codeString == "") ? "" : _newLine);
        _codeString += ("scr_spritesCustomOriginsAdd(" + _spriteName + ", " + _spriteOriginsArrayString + ");");
        print_set_style(UnknownEnum.Value_50313314);
        print("[SPRITES CUSTOM ORIGINS] Generated custom origins data for sprite " + _spriteName);
        print_reset_style();
        surface_free(_surface);
        buffer_delete(_surfaceBuffer);
    }
    
    _spriteIndex++;
}

clipboard_set_text(_codeString);
print_set_style(UnknownEnum.Value_38591321);
print("[SPRITES CUSTOM ORIGINS] Finished, data is in clipboard, paste whole text in script scr_spritesCustomOriginsMapInit");
print_reset_style();
instance_destroy();

enum UnknownEnum
{
    Value_38591321 = 38591321,
    Value_50313314 = 50313314
}
