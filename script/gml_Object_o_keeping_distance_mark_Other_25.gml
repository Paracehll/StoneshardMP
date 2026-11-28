var _damage = 40 + (2 * owner.STR);
var _crit_chance = 5 + (0.5 * owner.AGL) + (0.5 * owner.PRC);

with (owner)
{
    CRT = _crit_chance;
    Stagger_Chance += _damage;
}
