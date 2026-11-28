event_inherited();

if (instance_exists(owner))
{
    var _bleed_count = 0;
    
    with (o_unit)
    {
        if (scr_tile_distance(id, other.owner) <= other.owner.VSN)
            _bleed_count += scr_instance_in_list(6043, buffs, 0);
    }
    
    if (_bleed_count)
    {
        with (owner)
        {
            scr_temp_incr_atr("Weapon_Damage", 6 * _bleed_count, 1, id, id, 1);
            scr_temp_incr_atr("CTA", 9 * _bleed_count, 1, id, id, 1);
            scr_temp_incr_atr("CRT", 3 * _bleed_count, 1, id, id, 1);
        }
    }
}
