event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Cooldown_Reduction", -26);
    ds_map_add(other.data, "Hit_Chance", 6);
    ds_map_add(other.data, "Damage_Received", -9);
    ds_map_add(other.data, "VSN", 1);
}

buff_snd = -4;

if (scr_globaltile_dungeon_get("ascension_has_ended"))
    instance_destroy();
