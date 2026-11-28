if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

var _target = scr_tile_get_instance(x, y, 0, 0);
var _hit = 0;
var _stop = false;

if (_target && instance_exists(_target) && _target != owner && scr_can_be_broken(_target))
{
    target = _target;
    
    with (owner)
    {
        var _damage = Weapon_Damage;
        var _damage_mod = 0;
        var _crt = CRT;
        var _crt_mod = 0;
        var _stagger_chance = Stagger_Chance;
        var _lifesteal = Lifesteal;
        
        if (instance_is(_target, 3804) && faction_key == _target.faction_key)
        {
            _damage_mod = -66;
            _crt_mod = -100;
        }
        
        Weapon_Damage += _damage_mod;
        CRT += _crt_mod;
        Stagger_Chance += 66;
        Lifesteal += 33;
        _hit = scr_skill_attack();
        scr_skill_set_animation(12579, "dash_attack");
        Weapon_Damage = _damage;
        CRT = _crt;
        Stagger_Chance = _stagger_chance;
        Lifesteal = _lifesteal;
    }
    
    if (!object_is_ancestor(_target.object_index, o_unit))
    {
        with (owner)
        {
            scr_effect_create(5918, 2, id, id);
            scr_skill_set_animation(2326, "dashfail");
        }
    }
    
    scr_skill_create_impact(_target.x, _target.y);
}
else if (scr_pat_prototype(x, y, 0, 0) && _target != owner)
{
    _stop = true;
    
    with (owner)
    {
        scr_effect_create(5918, 2, id, id);
        scr_skill_set_animation(2326, "dashfail");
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
            scr_skill_set_animation(16604, "dashmiss");
    }
    
    instance_destroy();
}
