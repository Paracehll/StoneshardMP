event_inherited();
__dsDebuggerMapClear(data);
var _rest_modifier = scr_is_rest(5376) ? 2 : 1;
ds_map_add(data, "Morale_Change", -0.01 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1) * _rest_modifier);
ds_map_add(data, "Sanity_Change", -0.01 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1) * _rest_modifier);

if (!instance_exists(o_state_paranoia))
    scr_hearing_indicator_fake();
