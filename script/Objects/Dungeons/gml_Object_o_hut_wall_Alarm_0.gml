scr_normalizeTileObject();
var _isDungeon = instance_exists(o_dungeon_controller);
var _width = image_xscale;
var _height = image_yscale;
var _x = x div 26;
var _y = y div 26;

with (o_controller)
{
    for (var _w = 0; _w < _width; _w++)
    {
        for (var _h = 0; _h < _height; _h++)
        {
            var _globalX = _x + _w;
            var _globalY = _y + _h;
            
            if (!_isDungeon)
            {
                scr_collision_add(newgrid, _globalX, _globalY);
            }
            else
            {
                var _tile = scr_dungeonGetTile(_globalX, _globalY);
                
                if (_tile != -4 && _tile.Type != "Free")
                {
                    if (variable_struct_exists(_tile, "Clear") && _tile.Type != "Collision")
                    {
                    }
                    else
                    {
                        scr_collision_add(newgrid, _globalX, _globalY);
                    }
                }
            }
        }
    }
}

instance_destroy();
