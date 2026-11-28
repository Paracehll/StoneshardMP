event_inherited();
tile_grid_weight = 2;
alpha = 0;
blend = make_color_rgb(161, 0, 225);
duration = 0;
animation = scr_animationCreate(x, y, 4532, -y - 10, false, false, true);
golemsArray = array_create(0);
draw_x = x;
draw_y = y;
callerId = "sigil_" + string(x) + "_" + string(y);

AddGolem = function(arg0)
{
    array_push(golemsArray, arg0);
};

CheckGolemOwner = function(arg0)
{
    var _size = array_length(golemsArray);
    var i = _size - 1;
    
    while (i >= 0)
    {
        if (arg0 == golemsArray[i])
        {
            array_delete(golemsArray, i, 1);
            
            if (duration == -4)
                duration = irandom_range(17 - scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1), 24 - (2 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1)));
        }
        
        i--;
    }
};

var _savesSigils = scr_globaltile_dungeon_get("summoning");
var _size = array_length(_savesSigils);

for (var i = 0; i < _size; i++)
{
    var _saveSigilConst = _savesSigils[i].Id;
    
    if (_saveSigilConst == id)
        golemsArray = _saveSigilConst.Childrens;
}

scr_set_lt();
