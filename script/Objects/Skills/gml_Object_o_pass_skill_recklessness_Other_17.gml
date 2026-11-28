if (!instance_exists(o_player))
    exit;

__dsDebuggerMapClear(data);

if (scr_is_weapon_type_any_hand("2hsword"))
{
    var count = 0;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _x = o_player.x + (26 * i);
            var _y = o_player.y + (26 * j);
            var _enemy = scr_tile_get_instance(_x, _y, 0, 0);
            
            if (instance_exists(_enemy))
            {
                if (object_is_ancestor(_enemy.object_index, o_enemy))
                    count++;
            }
        }
    }
    
    if (count >= 2)
    {
        count = min(count, 3);
        ds_map_replace(data, "CRT", 3 * count);
        ds_map_replace(data, "CTA", 5 * count);
        ds_map_replace(data, "Damage_Received", -5 * count);
    }
}

event_inherited();
