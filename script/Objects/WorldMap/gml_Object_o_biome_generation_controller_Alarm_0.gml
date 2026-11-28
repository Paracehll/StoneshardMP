if (scr_globaltile_situation_exists("pest"))
{
    with (o_enemy)
    {
        if (typeID == "beast" && !object_is_ancestor(object_index, o_NPC) && !scr_instance_exists_in_list(92))
            scr_effect_create(92, 1, id, id);
    }
}
