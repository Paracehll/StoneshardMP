if (instance_exists(owner) && instance_exists(target))
{
    var _hit = 0;
    var _target_is_tile = target.object_index == o_attacked_target;
    
    if (!_target_is_tile)
    {
        with (owner)
            _hit = scr_skill_attack(other.type);
    }
    
    if (_target_is_tile || (_hit && instance_exists(target) && scr_chance_value(owner.AGL * 1.5)))
    {
        scr_create_fire_on_tile(target.x, target.y, owner, 2);
    }
    else
    {
        with (owner)
        {
            if (!is_player())
                scr_skill_change_KD_enemy("Torch_Strike", -4);
            else
                scr_skill_change_KD(3667, -4);
        }
    }
}

event_inherited();
