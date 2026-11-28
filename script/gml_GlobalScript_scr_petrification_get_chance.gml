function scr_petrification_get_chance()
{
    var _base_chance = 66;
    
    if (instance_exists(o_b_runic_power))
        _base_chance *= 1;
    
    return (_base_chance * (owner.Magic_Power + owner.Geomantic_Power)) / 100;
}
