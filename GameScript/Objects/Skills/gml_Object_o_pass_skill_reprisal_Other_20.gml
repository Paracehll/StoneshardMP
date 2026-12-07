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
        var _count = 0;
        var _wound = scr_instance_in_list(5965, _target.buffs, 1);
        
        if (is_array(_wound))
        {
            for (var i = 0; i < array_length(_wound); i++)
                _count += _wound[i].form;
        }
        
        if (_count > 0)
        {
            with (owner)
            {
                Hit_Chance += (_count * 4);
                FMB -= (_count * 4);
            }
        }
        
        has_wound = _count > 0;
    }
}
