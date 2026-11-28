ds_map_replace(data, "Duration_Resistance", 0.15);
var _count = 0;
var _count_head = 0;
var _count_legs = 0;
var _count_torso = 0;
var _count_hands = 0;

with (o_armor_basic_slot_parent)
{
    with (children)
    {
        var _duration = scr_inv_atr("Duration");
        var _maxDuration = scr_inv_atr("MaxDuration");
        
        if (!__is_undefined(_duration) && !__is_undefined(_maxDuration))
        {
            if (_duration >= (_maxDuration * 0.8))
            {
                if (other.object_index == o_inv_armor)
                    _count_torso++;
                else if (other.object_index == o_inv_head)
                    _count_head++;
                else if (other.object_index == o_inv_gloves)
                    _count_hands++;
                else if (other.object_index == o_inv_boots)
                    _count_legs++;
                
                _count++;
            }
        }
    }
}

ds_map_replace(data, "Bleeding_Resistance_Head", 5 * _count_head);
ds_map_replace(data, "Bleeding_Resistance_Tors", 5 * _count_torso);
ds_map_replace(data, "Bleeding_Resistance_Hands", 5 * _count_hands);
ds_map_replace(data, "Bleeding_Resistance_Legs", 5 * _count_legs);
ds_map_replace(data, "Crit_Avoid", 3 * _count);
event_inherited();
