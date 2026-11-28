event_inherited();
target = collision_point(mouse_x, mouse_y, o_unit, 0, 0);
var _array_length = array_length(target_array);

for (var i = 0; i < _array_length; i++)
{
    if (target == target_array[i])
    {
        target = -4;
        break;
    }
}

if (instance_exists(target) && instance_is(target, 3804) && !target.Unbreakable && !target.is_poly_cell && !target.no_tp && target.size != "giant")
{
    var _can_interract = scr_skill_can_interact();
    
    if (_can_interract)
    {
        array_push(target_array, target);
        var _id = id;
        
        with (target)
        {
            scr_audio_play_at(219);
            array_push(_id.mark_array, scr_onUnitEffectCreate(id, 9475, -153, 0, 0, true));
        }
        
        use_count--;
        
        if (use_count == 0)
            scr_skill_prepare_to_use(_can_interract);
    }
    else
    {
        scr_skill_denied();
    }
}
else
{
    scr_skill_denied();
    
    if (giant_skill_denied != -4)
        giant_skill_denied();
}
