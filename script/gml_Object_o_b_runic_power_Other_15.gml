if (scr_passive_skill_is_open(6540, owner))
    max_stage = 4;

event_inherited();

if (instance_exists(owner))
{
    var _count = stage;
    var _mp = 0;
    
    if (scr_passive_skill_is_open(6541, owner))
    {
        _mp = -nearest_boulder_count * 1;
        _count -= nearest_boulder_count;
    }
    
    if (_count)
        _mp += (-3 * _count);
    
    var double_bonus = 1;
    
    with (target)
    {
        __dsDebuggerMapClear(other.data);
        ds_map_add(other.data, "Abilities_Energy_Cost", -10 * other.stage * double_bonus);
        ds_map_add(other.data, "Magic_Power", 5 * other.stage * double_bonus);
        ds_map_add(other.data, "Geomantic_Power", 10 * other.stage * double_bonus);
        ds_map_add(other.data, "MP_turn", _mp);
    }
}
