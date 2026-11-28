if (faction_key == "Player")
{
    var _id = id;
    
    with (o_enemy)
    {
        if (visible && typeID != "beast" && typeID != "undead")
            ds_list_add(trap_found_list, _id);
    }
}
