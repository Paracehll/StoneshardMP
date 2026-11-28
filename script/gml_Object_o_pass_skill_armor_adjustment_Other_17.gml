event_inherited();
__dsDebuggerMapClear(data);
var _light_armor_count = 0;
var _heavy_armor_count = 0;
var _mid_armor_count = 0;
var _id = id;

with (o_armor_basic_slot_parent)
{
    with (children)
    {
        if (equipped)
        {
            if (Weight == "Heavy")
            {
                _heavy_armor_count++;
            }
            else if (Weight == "Light")
            {
                _light_armor_count++;
                var _value = 25;
                var _base_value = scr_inv_param_slot("DEF", other.object_index);
                _value = max(2, (_base_value * _value) / 100);
                
                if (other.object_index == o_inv_boots)
                    ds_map_add(_id.data, "Legs_DEF", _value);
                else if (other.object_index == o_inv_gloves)
                    ds_map_add(_id.data, "Arms_DEF", _value);
                else if (other.object_index == o_inv_armor)
                    ds_map_add(_id.data, "Body_DEF", _value);
                else
                    ds_map_add(_id.data, "Head_DEF", _value);
            }
            else
            {
                var _value = 8;
                
                if (other.object_index == o_inv_boots)
                    ds_map_add(_id.data, "Bleeding_Resistance_Legs", _value);
                else if (other.object_index == o_inv_gloves)
                    ds_map_add(_id.data, "Bleeding_Resistance_Hands", _value);
                else if (other.object_index == o_inv_armor)
                    ds_map_add(_id.data, "Bleeding_Resistance_Tors", _value);
                else
                    ds_map_add(_id.data, "Bleeding_Resistance_Head", _value);
                
                _mid_armor_count++;
            }
        }
    }
}

if (_heavy_armor_count)
{
    var _mp_resroration = 2;
    var _mp = 5;
    ds_map_add(data, "MP_Restoration", _mp_resroration * _heavy_armor_count);
    ds_map_add(data, "MP", _mp * _heavy_armor_count);
}

if (_mid_armor_count)
{
    var _evs = 3;
    ds_map_add(data, "EVS", _evs * _mid_armor_count);
}

if (_light_armor_count)
    ds_map_add(data, "Damage_Received", -2 * _light_armor_count);
