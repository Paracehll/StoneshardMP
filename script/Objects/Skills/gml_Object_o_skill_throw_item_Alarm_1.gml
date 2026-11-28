with (parent)
{
    other.is_weapon = ds_map_find_value(data, "Metatype") == "Weapon";
    
    if (object_is_ancestor(object_index, o_inv_bag_parent))
    {
        var _stack = ds_map_find_value(data, "Stack");
        Weight = "Medium";
        
        if (_stack < 500)
            Weight = "Light";
        else if (_stack > 1000)
            Weight = "Heavy";
    }
}

with (o_player)
    lock_movement = false;

var _k = 1;

if (is_weapon)
{
    _k = scr_weapon_balance(parent, "Range");
}
else
{
    if (parent.Weight == "Very Heavy")
        _k = 0.2;
    
    if (parent.Weight == "Heavy")
        _k = 0.4;
    else if (parent.Weight == "Medium")
        _k = 0.6;
    else if (parent.Weight == "Light")
        _k = 1;
    else if (parent.Weight == "Very Light")
        _k = 1.2;
    else if (parent.Weight == "Net")
        _k = 0.6;
}

range = isSlingThrow ? owner.range : floor(5 * _k);

if (instance_exists(parent))
    range += parent.throw_range_debuff;

event_user(2);

if (!success)
{
    is_activate = false;
    global.skill_activate = false;
    
    with (o_player)
        lock_movement = false;
    
    instance_destroy();
}
