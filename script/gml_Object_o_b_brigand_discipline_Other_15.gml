event_inherited();
var _dungeon_tier = 1;
var _ally_target_tier_max_count = 0;
var _ally_target_tier_min_count = 0;
var _ally_target_count = 0;

with (target)
{
    var _ally_target_array = scr_enemy_find_ally_target(true, false, VSN, true, true, true);
    _dungeon_tier = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1);
    _ally_target_count = array_length(_ally_target_array);
    
    for (var i = 0; i < _ally_target_count; i++)
    {
        var _target = _ally_target_array[i];
        
        if (_target.Tier > Tier)
            _ally_target_tier_max_count++;
        else if (_target.Tier < Tier)
            _ally_target_tier_min_count++;
    }
}

_ally_target_tier_min_count = min(3, _ally_target_tier_min_count);
_ally_target_tier_max_count = min(3, _ally_target_tier_max_count);
_ally_target_count = min(3, _ally_target_count);
ds_map_replace(data, "Cooldown_Reduction", -3 * _dungeon_tier * _ally_target_tier_min_count);
ds_map_replace(data, "Damage_Received", -3 * _dungeon_tier * _ally_target_tier_min_count);
ds_map_replace(data, "Weapon_Damage", 3 * _dungeon_tier * _ally_target_tier_max_count);
ds_map_replace(data, "Hit_Chance", 3 * _dungeon_tier * _ally_target_tier_max_count);
ds_map_replace(data, "Abilities_Energy_Cost", -5 * _ally_target_count);
ds_map_replace(data, "Morale_Factor", -20 * _ally_target_count);
