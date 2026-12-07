var targ = ds_grid_get_ext(o_controller.posgrid, x div 26, y div 26);

if (targ > 0)
{
    if (instance_exists(targ))
    {
        if (!unit_only || object_is_ancestor(targ.object_index, o_unit))
        {
            if (scr_can_be_broken(targ) || object_is_ancestor(object_index, c_skill_aura_smoke))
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
