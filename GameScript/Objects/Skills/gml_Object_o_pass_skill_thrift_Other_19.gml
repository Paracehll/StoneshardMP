event_inherited();

if (is_open && close_combat)
{
    if (!scr_is_weapon_type_shooting())
    {
        var _is_crossbow = false;
        
        with (o_weapon_slot_parent)
        {
            with (deactivated_children)
            {
                if (isCrossbow && haveAmmunitionSlot)
                    _is_crossbow = true;
            }
        }
        
        if (_is_crossbow)
            scr_crossbow_insert_bolt(false, true);
        
        save_counter = 1;
    }
}
