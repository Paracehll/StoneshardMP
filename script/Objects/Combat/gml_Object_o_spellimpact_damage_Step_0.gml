event_inherited();

if (image_index > 0)
{
    if (!is_created)
    {
        is_created = true;
        var targ = ds_grid_get_ext(o_controller.posgrid, x div 26, y div 26);
        
        if (targ > 0 && instance_exists(targ))
        {
            if (scr_can_be_broken(targ))
            {
                if (scr_skill_check_target_repeat(targ))
                {
                    target = targ;
                    event_user(1);
                }
            }
        }
    }
}
