if (image_index > luft && !is_created)
{
    var _target = scr_tile_get_instance(x, y, 0, 0);
    
    if (_target && (object_is_ancestor(_target.object_index, o_enemy) || object_is_ancestor(_target.object_index, o_player)))
    {
        if (scr_skill_check_target_repeat(_target))
            event_user(1);
    }
    
    is_created = true;
}
