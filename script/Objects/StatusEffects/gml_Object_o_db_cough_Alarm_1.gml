if (scr_instance_exists_in_list(7247, target.buffs))
{
    actionsLogDrop = false;
    instance_destroy();
    exit;
}
else if (!object_is_ancestor(target.object_index, c_ghoul))
{
    if (target.typeID == "undead" || target.typeID == "spectre" || target.typeID == "spawner")
    {
        actionsLogDrop = false;
        instance_destroy();
        exit;
    }
}

event_inherited();
