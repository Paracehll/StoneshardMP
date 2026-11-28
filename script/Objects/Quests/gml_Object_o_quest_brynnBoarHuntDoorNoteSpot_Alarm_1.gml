if (!scr_npc_lines_brynn_hunt_is_quest_available())
{
    if (!instance_exists(o_loot_note_toolshop))
    {
        with (instance_create_depth(x, y, depth, o_loot_note_toolshop))
            depthshift = other.depthshift;
    }
}
else
{
    instance_destroy(o_loot_note_toolshop);
}

if (scr_dialogue_complete("__brynnBoarHunt_flag_failed") && !instance_exists(o_loot_order_toolshop))
{
    with (instance_create_depth(x, y, depth, o_loot_order_toolshop))
        depthshift = other.depthshift;
}

instance_destroy();
