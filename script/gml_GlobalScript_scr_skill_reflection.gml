function scr_skill_reflection(arg0, arg1 = -4, arg2 = false)
{
    if (instance_exists(arg0) && scr_instance_exists_in_list(3968, arg0.buffs))
    {
        with (arg0)
            scr_audio_play_at(2382);
        
        scr_animationCreate(arg0.x, arg0.y, 16851, arg0.depth - 1, false, true);
        
        with (o_unit)
        {
            if (id != arg0 && arg1 != id)
            {
                if (arg2 && (no_tp || size == "giant"))
                {
                }
                else if (scr_tile_distance(id, arg0) <= 8 && is_visible() && !scr_instance_exists_in_list(3968))
                {
                    reflection_attacker = arg0;
                    arg0 = id;
                    break;
                }
            }
        }
    }
    
    return arg0;
}
