event_inherited();
scr_param("Test Dummy");
part_order = 0;
is_agred = true;
combat_array = [];
threat_array = [];
flee_array = [];
faction_key = "";
skill_counter = 0;
var _skill_array = global.skills_stat_csv;
var _array_length = array_length(_skill_array);

for (var _i = 0; _i < _array_length; _i++)
{
    var _object_id = _skill_array[_i][1];
    
    if (object_exists(__asset_get_index(_object_id)))
    {
        var _skill_id = _skill_array[_i][0];
        var _skillAsset = __asset_get_index("o_skill_" + string_lower(_skill_id) + "_ico");
        
        if (object_exists(_skillAsset))
            scr_create_skill_map(_skill_id);
    }
}
