target = scr_tile_get_instance(x, y);

if (target < 0 || __is_undefined(target))
    target = id;

if (!instance_exists(target))
    target = id;

if (instance_exists(target))
{
    if (!scr_can_be_broken(target))
    {
        target = id;
    }
    else if (object_is_ancestor(target.object_index, o_abstract_stuff) || object_is_ancestor(target.object_index, o_transitions_door))
    {
        if (!target.can_broke)
            target = id;
    }
    
    if (target != id)
    {
        if (scr_skill_check_target_repeat(target, false))
        {
            with (object_index)
            {
                if (main_owner == other.main_owner)
                    array_push(target_execute_array, other.target);
            }
        }
        else
        {
            target = id;
        }
    }
}

if (shift_angle == 0)
{
    is_middle = true;
    
    if (instance_exists(owner))
        direct_angle = point_direction(x, y, owner.x, owner.y);
}

owner = main_owner;
var _he_zone_prev = -4;

if (variable_global_exists("he_zone"))
    _he_zone_prev = global.he_zone;

global.he_zone = id;
event_perform_object(spell, ev_other, ev_user0);
global.he_zone = _he_zone_prev;
scr_skills_check_simple_targets();
instance_destroy();
