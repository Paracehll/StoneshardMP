event_inherited();
var _keyMap = "head";
var condition = ds_map_find_value(owner.Body_Parts_map, _keyMap);
var _injury_index = -4;

if (condition >= 0 && condition < 100)
{
    for (var i = 3; i >= 1; i--)
    {
        _injury_index = scr_instance_exists_in_list(__asset_get_index("o_db_inj_" + _keyMap + string(i)), owner.buffs);
        
        if (_injury_index)
            break;
    }
}

if (!_injury_index)
{
    _keyMap = "tors";
    
    if (condition >= 0 && condition < 100)
    {
        for (var i = 3; i >= 1; i--)
        {
            _injury_index = scr_instance_exists_in_list(__asset_get_index("o_db_inj_" + _keyMap + string(i)), owner.buffs);
            
            if (_injury_index)
                break;
        }
    }
}

if (!_injury_index)
{
    with (o_db_light_wound)
    {
        if (target == other.owner)
        {
            _keyMap = Body_Part;
            _injury_index = id;
        }
    }
    
    with (o_db_wound)
    {
        if (target == other.owner)
        {
            _keyMap = Body_Part;
            _injury_index = id;
        }
    }
    
    with (o_db_deep_wound)
    {
        if (target == other.owner)
        {
            _keyMap = Body_Part;
            _injury_index = id;
        }
    }
}

if (_injury_index)
{
    var _changeValue = scr_consum_get_attribute_from_tables("splint", "Condition");
    condition = ds_map_find_value(owner.Body_Parts_map, _keyMap);
    ds_map_replace(owner.Body_Parts_map, _keyMap, min(100, condition + _changeValue));
    
    with (_injury_index)
        scr_inst_change_buffs(__asset_get_index(object_get_name(object_index) + "_stabil"));
}

with (owner)
{
    var _data = ds_map_find_value(global.consum_stat_data, "splint");
    scr_consum_use(_data, id, "splint");
    
    if (visible)
    {
        with (instance_create_depth(x, y - 26 - 13, 0, o_gui_animation))
            charges = 1;
        
        scr_audio_play_at(966, 30);
    }
}
