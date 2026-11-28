function scr_instance_nearest_npc_smart_all(arg0 = true)
{
    if (!instance_exists(o_player))
        return -4;
    
    var _distance = 99999;
    var _check_distance = _distance;
    var _id = -4;
    var _player = o_player.id;
    var _player_x = _player.x div 26;
    var _player_y = _player.y div 26;
    
    with (o_NPC)
    {
        if (!is_simple && state != "KO")
        {
            var _to_player = scr_tile_distance(id, 5376);
            
            if (_to_player > VSN)
            {
            }
            else if (scr_enemy_line_of_sight(id, _player_x, _player_y, los_flags))
            {
                if (_to_player < _check_distance)
                {
                    _check_distance = _to_player;
                    _id = id;
                }
            }
        }
    }
    
    return _id;
}
