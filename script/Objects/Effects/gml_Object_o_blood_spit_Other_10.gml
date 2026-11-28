if (!instance_exists(owner) || !instance_exists(target))
    exit;

Unholy_Damage = 13;
Caustic_Damage = 9;
var _id = id;

with (owner)
    scr_pure_damage(_id, id, 0.03 * max_hp);

event_inherited();

if (!is_shield_block)
{
    with (target)
        scr_temp_incr_atr("Unholy_Resistance", -6, 14);
}

event_user(1);
