if (!instance_exists(o_player))
    exit;

var _player = instance_nearest(x, y, o_player);
var _dist = scr_tile_distance(id, _player);

if (_dist <= 1)
    scr_npc_change_animation(5032);
else
    alarm[11] = 3;
