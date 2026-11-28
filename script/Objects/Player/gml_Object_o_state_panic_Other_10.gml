event_inherited();
panicBaseStatsUpdate();

if (scr_psy_get("MoraleSituational") == 0 && isCanDropWeapon)
{
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (!ds_map_find_value(data, "is_cursed"))
            {
                forced_drop = true;
                event_user(15);
            }
        }
    }
    
    isCanDropWeapon = false;
    scr_random_speech("panic");
}
