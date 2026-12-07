if (instance_exists(target) && instance_exists(owner))
{
    var _key = "";
    var _resistance = "";
    
    with (target)
    {
        _key = scr_choose_body_part();
        _resistance = scr_get_body_resistance(id, _key);
    }
    
    var _bleed_chance = (40 + owner.PRC) - _resistance;
    
    if (scr_chance_value(_bleed_chance))
        scr_bleedChange(target, _key, irandom_range(6, 12), _resistance, owner);
    
    do_bleed();
}
