event_inherited();
var _count = find_unic_ally();

if (_count > 0)
{
    with (owner)
    {
        scr_temp_incr_atr("max_hp", 6 * _count, 1, id, id);
        scr_temp_incr_atr("Weapon_Damage", 6 * _count, 1, id, id);
    }
}
