if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

var _target = scr_tile_get_instance(x, y, 0, 0);
var hit = 0;
var _stop = false;

if (_target && instance_exists(_target) && _target != owner && scr_can_be_broken(_target))
{
    target = _target;
    var _knockback_chance = 99;
    var _damage = 666;
    
    with (owner)
    {
        var _wd = Weapon_Damage;
        var _knockback = Knockback_Chance;
        var _hit_chance = Hit_Chance;
        Weapon_Damage += _damage;
        Knockback_Chance += _knockback_chance;
        Hit_Chance = 200;
        hit = scr_skill_attack();
        scr_skill_set_animation(7720, "dash_attack");
        Weapon_Damage = _wd;
        Knockback_Chance = _knockback;
        Hit_Chance = _hit_chance;
    }
    
    if (!object_is_ancestor(_target.object_index, o_unit))
    {
        with (owner)
        {
            scr_effect_create(5918, 2, id, id);
            scr_skill_set_animation(7725, "dashfail");
        }
    }
    
    scr_skill_create_impact(_target.x, _target.y);
    _stop = true;
}
else if (scr_pat_prototype(x, y, 0, 0) && _target != owner)
{
    _stop = true;
    
    with (owner)
    {
        scr_effect_create(5918, 2, id, id);
        scr_skill_set_animation(7725, "dashfail");
    }
}
else
{
    with (owner)
        scr_change_coordinat(other.x, other.y);
}

if (_stop)
{
    with (object_index)
    {
        is_execute = true;
        instance_destroy();
    }
}
else
{
    if (instance_number(object_index) == 1)
    {
        with (owner)
            scr_skill_set_animation(7722, "dashmiss");
    }
    
    instance_destroy();
}
