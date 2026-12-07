target = -4;
var _is_player_owner = is_player(owner);

if (!_is_player_owner && instance_exists(owner))
    target_array = [owner.target];

var _size = array_length(target_array);

if (_size)
{
    if (!target_is_different)
    {
        for (var i = 0; i < (_size - 1); i++)
        {
            if (target_array[i] != target_array[i + 1])
            {
                target_is_different = true;
                break;
            }
        }
    }
    
    target = target_array[0];
    array_delete(target_array, 0, 1);
}

if (instance_exists(owner) && instance_exists(target))
{
    if (throw_count == 2)
        scr_skill_call_buff(6071, owner);
    
    var _target;
    
    with (owner)
    {
        force_attack = true;
        
        if (_is_player_owner)
        {
            if (isCrossbowman)
                other.is_crossbow = true;
        }
        else
        {
            other.is_crossbow = isCrossbowmanEnemy;
        }
        
        if (other.target.object_index == o_attacked_target)
        {
            _target = other.target;
        }
        else
        {
            _target = scr_shoot_target_miss(other.target, id);
            
            if (!instance_exists(_target))
                _target = other.target;
        }
    }
    
    var _arrow;
    
    if (_target && instance_exists(_target))
    {
        var _wd, _daze_chance;
        
        if (throw_count == 2)
        {
            _wd = -40 + owner.AGL;
            _daze_chance = 20 + owner.STR + owner.PRC;
        }
        else
        {
            _wd = 0;
            _daze_chance = 0;
        }
        
        with (owner)
        {
            Weapon_Damage += _wd;
            Daze_Chance += _daze_chance;
            scr_skill_call_passive(6497, id);
            _arrow = scr_throw(_target, false, other.target);
            scr_setside(_target);
        }
        
        array_push(arrow_id_array, _arrow);
        
        if (_arrow)
        {
            target = _target;
            
            with (_arrow)
            {
                if (other.throw_count == 2 && !other.is_crossbow)
                    skip_turn = false;
                
                is_skill = true;
            }
        }
    }
    
    if (!(throw_count == 1 || is_crossbow))
        alarm[0] = 15;
    
    throw_count--;
    
    if (is_crossbow)
    {
        throw_count = 0;
        
        if (_is_player_owner)
            scr_crossbow_insert_bolt(false, false, false);
        else
            crossbowIsLoaded = true;
    }
    
    if (!_arrow)
        event_inherited();
}
else
{
    turn_change = true;
    event_inherited();
}
