event_inherited();
loot_list = __dsDebuggerListDestroy(loot_list);

with (o_dialogue)
    is_activate = true;

if (!instance_exists(o_dialogue))
{
    with (o_floor_target)
        alarm[0] = 1;
}

instance_destroy(background);
instance_destroy(block_gui);
