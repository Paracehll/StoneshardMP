with (owner)
{
    if (instance_exists(other.target) && object_is_ancestor(other.target.object_index, o_unit) && is_deal_damage)
    {
        scr_hit_deformation(other.target, 5660);
        
        with (other.target)
        {
            with (scr_guiAnimation(1009, 1, 1, 0))
                scr_set_lt();
        }
        
        var _target = other.target;
        var _main = scr_effect_create(6092, 2, id, _target, 2);
        var _duration = 3;
        
        if (object_is_ancestor(other.target.object_index, o_unit))
            _duration = 4;
        
        scr_effect_create(6093, 2, _target, id, 2);
    }
}

if (!turn_change)
    instance_destroy();
