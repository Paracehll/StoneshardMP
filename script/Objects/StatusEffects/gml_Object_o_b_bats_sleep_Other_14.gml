stage = 0;
var _tile = coord_array;

with (target)
{
    scr_skill_set_animation(16333, "fly_to_tile");
    target = 5376;
    ai_is_on = true;
    var _is_full_coord = true;
    
    if (!instance_exists(o_player))
    {
        target = id;
        scr_change_coordinat(x_start, y_start, id, true);
        _tile = scr_tile_around_target(target, 5);
        _is_full_coord = false;
    }
    
    if (!array_length(_tile))
    {
        _tile = scr_tile_around_target(target, 2);
        _is_full_coord = false;
    }
    
    if (array_length(_tile))
    {
        if (!_is_full_coord)
            scr_change_coordinat(target.x + _tile[0], target.y + _tile[1], id, true);
        else
            scr_change_coordinat(_tile[0], _tile[1], id, true);
        
        with (other.id)
            instance_destroy();
        
        scr_audio_play_at(300);
        scr_unitRenderHiddenUpdate(id, false);
    }
    else
    {
        instance_destroy_enemy_not_execute();
    }
}
