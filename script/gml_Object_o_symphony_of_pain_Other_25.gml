var _pain = 0;

with (target)
    _pain = is_player() ? scr_atr("Pain") : Pain;

with (owner)
{
    Weapon_Damage += (_pain * 0.5);
    Bodypart_Damage += ((max_hp - HP) / (max_hp / 100));
}
