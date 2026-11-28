event_inherited();
save_counter++;
var _name = scr_actionsLogGetName(id);
var _owner = owner;

if (save_counter == 3 || save_counter == 6)
{
    with (o_unit)
    {
        if (scr_enemy_vision_check(id, _owner))
        {
            if (typeID == "undead")
            {
                scr_restore_hp(id, 0.09 * max_hp, _name);
                
                with (scr_guiAnimation(1629, 1, 1, 0))
                    scr_set_lt();
            }
            else
            {
                scr_temp_effect_update(other.object_index, id, "Unholy_Resistance", -9, 9, 5);
            }
        }
    }
}

if (save_counter == 6)
{
    with (owner)
    {
        if (skill_target)
        {
            with (skill_target)
            {
                if (object_is_ancestor(object_index, o_abstract_corpse))
                    is_busy = true;
            }
        }
    }
    
    scr_ressurection(100, 0.33, 1, owner.VSN, false, 1);
    save_counter = 0;
}
