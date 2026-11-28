event_inherited();
save_counter++;

if (save_counter >= 15)
{
    save_counter = 0;
    
    with (owner)
    {
        if (other.wound_key != "")
        {
            ds_map_replace(Body_Parts_map, other.wound_key, 100);
            scr_restore_hp(id, 0.15 * max_hp, scr_actionsLogGetName(other.id));
            other.wound_key = "";
        }
    }
}
