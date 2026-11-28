if (!instance_exists(owner) || !instance_exists(target))
    exit;

event_inherited();

if (damage_done > 0)
{
    if (instance_exists(target))
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            var _body_part = target.Body_Part_DEF;
            var _value = 0.1 * variable_instance_get(target, _body_part);
            scr_temp_effect_update(object_index, target, _body_part, -_value, 10, 5);
        }
    }
}

event_user(1);
