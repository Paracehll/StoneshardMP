corpse_image_index = 0;
event_inherited();

if (is_full_destroy)
{
    if (duration <= 0)
    {
        var _name = scr_actionsLogGetName(id);
        
        with (o_manticore)
        {
            scr_restore_hp(id, 0.04 * max_hp, _name);
            scr_restore_mp(id, 0.08 * max_mp, _name);
        }
    }
    
    scr_animatedDeathCreate(7105, true, true);
}
