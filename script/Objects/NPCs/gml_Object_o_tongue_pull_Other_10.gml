event_user(1);
var _hit = 0;

with (owner)
    _hit = scr_skill_attack("noWeapon");

if (instance_exists(target) && _hit)
{
    if (scr_chance_value(99 - target.Knockback_Resistance))
        scr_cast_knockback(owner, target, min(scr_tile_distance(owner, target) - 1, 4), true);
}
