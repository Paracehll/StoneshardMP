if (instance_exists(target))
{
    var _resistance = scr_get_body_resistance(target, "tors");
    
    if (scr_chance_value(Bleeding_Chance - _resistance))
    {
        scr_bleedChange(target, "tors", 9, _resistance);
        Bleeding_Chance = 0;
    }
    else if (Bleeding_Chance < 15)
    {
        Bleeding_Chance += 0.5;
    }
}

event_inherited();
