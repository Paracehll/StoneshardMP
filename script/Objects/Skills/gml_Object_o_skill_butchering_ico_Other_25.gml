event_inherited();

if (!instance_exists(o_player))
    exit;

if (instance_exists(target) && object_is_ancestor(target.object_index, o_abstract_corpse))
    can_skill_use = scr_can_use_flaying(target);

if (can_skill_use)
{
    var _is_ready = false;
    
    with (o_inv_slot)
    {
        if (is_weapon)
        {
            if (type == "axe" || type == "sword" || type == "dagger" || type == "2hsword" || type == "2haxe")
            {
                _is_ready = true;
                break;
            }
        }
    }
    
    can_skill_use = _is_ready;
}
