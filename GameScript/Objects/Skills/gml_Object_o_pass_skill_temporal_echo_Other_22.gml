event_inherited();

if (instance_exists(owner))
{
    if (scr_instance_exists_in_list(5204, owner.buffs))
        save_counter += damage;
}
