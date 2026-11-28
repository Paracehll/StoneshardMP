event_inherited();

if (!is_open)
    exit;

if (!instance_exists(owner))
    exit;

var _target = target;

if (!instance_exists(_target))
    exit;

if (is_enemy_skill || scr_is_weapon_type_any_hand("axe"))
{
    if (object_is_ancestor(_target.object_index, o_unit))
    {
        if (_target.HP <= (_target.max_hp * 0.5) || math_round(_target.HP) >= (_target.max_hp * 0.9))
        {
            with (owner)
                Weapon_Damage += 12;
        }
    }
}
