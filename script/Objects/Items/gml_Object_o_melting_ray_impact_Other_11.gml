if (!instance_exists(o_player))
    exit;

event_inherited();
var _sec_damage = 1 + (0.2 * enemy_count);
Fire_Damage = 10 * (1 + (owner.Pyromantic_Power / 100)) * _sec_damage;
scr_skill_damage();

with (o_pass_skill_excess_heat)
{
    target = other.target;
    event_user(3);
}
