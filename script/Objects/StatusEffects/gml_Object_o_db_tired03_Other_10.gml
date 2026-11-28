event_inherited();

with (target)
{
    other.stage += 0.2;
    var _value = other.stage;
    
    if (_value != 0.2)
    {
        ds_map_replace(other.data, "max_hp", -_value);
        
        if (scr_actionsLogVisible(id))
            scr_actionsLog("fatigueDamage", [scr_actionsLogGetName(id)]);
    }
    
    if (scr_chance_value(1))
        scr_effect_create(5925, irandom_range(3, 6));
}
