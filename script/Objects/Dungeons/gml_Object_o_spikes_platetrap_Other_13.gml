event_inherited();

if (Bodypart != "")
{
    if (instance_exists(target))
    {
        var _bleedResist = target.Bleeding_Resistance;
        
        if (is_player(target))
            _bleedResist = target.Bleeding_Resistance_Legs;
        
        if (scr_chance_value(100 - _bleedResist))
            scr_bleedChange(target, Bodypart, 8, _bleedResist);
    }
}
