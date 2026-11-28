event_inherited();

if (!instance_exists(o_player))
    exit;

if (!can_skill_use)
    exit;

var _is_can_use = false;

if (instance_exists(target) && object_is_ancestor(target.object_index, o_enemy))
{
    if (scr_instance_exists_in_list(9587, target.buffs) || scr_instance_exists_in_list(4934, target.buffs))
        _is_can_use = true;
}
else
{
    with (o_enemy)
    {
        if (visible)
        {
            if (scr_instance_exists_in_list(9587) || scr_instance_exists_in_list(4934))
            {
                _is_can_use = true;
                break;
            }
        }
    }
}

if (!_is_can_use)
    can_skill_use = false;
