event_inherited();

if (instance_exists(target))
{
    ds_map_set(data, "Fatigue_Gain", -25);
    ds_map_set(data, "Toxicity_Change", 0.08 + (0.02 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1) * (1 - (target.Poison_Resistance_Head / 100))));
}
