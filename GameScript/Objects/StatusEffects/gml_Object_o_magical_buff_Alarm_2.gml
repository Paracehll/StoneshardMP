event_inherited();

if (!is_load && object_index != o_db_wormhole)
{
    with (target)
    {
        if (scr_passive_skill_is_open(3555, id))
        {
            if (!scr_instance_exists_in_list(833))
                scr_effect_create(833, 1, id, id);
        }
    }
}
