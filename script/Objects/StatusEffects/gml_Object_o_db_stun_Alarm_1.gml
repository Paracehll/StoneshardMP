event_inherited();

with (target)
{
    ds_list_add(lock_turn, true);
    ds_list_add(lock_attack, true);
    ds_list_add(lock_skills, true);
    ds_list_add(lock_spells, true);
    ds_list_add(lock_items, true);
}

if (!is_load && instance_exists(target))
{
    if (scr_instance_exists_in_list(object_index, target.buffs))
    {
        instance_destroy();
    }
    else
    {
        target_diss = 200;
        
        with (o_pass_skill_never_again)
        {
            if (owner == other.target.id)
            {
                buff_id = other.id;
                event_user(3);
            }
        }
    }
}
