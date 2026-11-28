scr_normalizeTileObject();
var _width = image_xscale;
var _height = image_yscale;
var _tileSprite, _isCave;

if (instance_exists(o_dungeon_controller))
{
    _tileSprite = o_dungeon_controller.settings.FloorSprite;
    var _floorDecals = o_dungeon_controller.settings.FloorDecals;
    _isCave = o_dungeon_controller.settings.DungeonType == "Cave";
}
else
{
    _tileSprite = instance_exists(o_controller) ? o_controller.floorSprite : 10209;
    var _floorDecals = [];
    _isCave = false;
}

var _maxTileNumber = (sprite_get_width(_tileSprite) div 26) - 1;
var _tilegrid = __dsDebuggerGridCreate(_width, _height);
var _maxWidth = ds_grid_width(_tilegrid) - 1;
var _maxHeight = ds_grid_height(_tilegrid) - 1;

var RandomWithExept = function(arg0, arg1)
{
    var _index = 0;
    var _isOk;
    
    do
    {
        _isOk = true;
        _index = irandom_range(arg1[0], arg1[1]);
        
        for (var h = 0; h < array_length(arg0); h++)
            _isOk &= (_index != arg0[h]);
    }
    until (_isOk);
    
    return _index;
};

for (var i = 0; i < _width; i++)
{
    for (var j = 0; j < _height; j++)
    {
        var _direction = [[0, -1], [-1, 0]];
        var _exeptArray = array_create(0);
        
        for (var g = 0; g < 2; g++)
        {
            var _check = _direction[g];
            var _neibourX = clamp(i + _check[0], 0, _maxWidth);
            var _neibourY = clamp(j + _check[1], 0, _maxHeight);
            var _checkValue = ds_grid_get(_tilegrid, _neibourX, _neibourY);
            
            if (!__is_undefined(_checkValue))
                array_push(_exeptArray, _checkValue);
        }
        
        var _index = irandom_range(0, _maxTileNumber);
        ds_grid_set(_tilegrid, i, j, _index);
        var _minMaxTileNumber = [0, 1];
        var _half = _maxTileNumber div 2;
        
        if (scr_chance_value(70))
            _minMaxTileNumber = [0, _half];
        else
            _minMaxTileNumber = [_half + 1, _maxTileNumber];
        
        _index = RandomWithExept(_exeptArray, _minMaxTileNumber);
        var _left = _index * 26;
        ds_grid_set(_tilegrid, i, j, _index);
        var _x = x + (i * 26);
        var _y = y + (j * 26);
        tile_add(_tileSprite, _left, 0, 26, 26, _x, _y, 200);
        
        if (_isCave)
        {
            if (!scr_pat_prototype(_x, _y))
                instance_create_depth(_x, _y, 0, o_smallstoneCaveGrow);
        }
    }
}

_tilegrid = __dsDebuggerGridDestroy(_tilegrid);
instance_destroy();
