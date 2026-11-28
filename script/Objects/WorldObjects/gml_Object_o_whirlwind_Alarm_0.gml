if (instance_exists(owner) && instance_exists(target))
{
    if (destroy_after_hit)
    {
        event_inherited();
        exit;
    }
    
    var xx = owner.x;
    var yy = owner.y;
    var _destroy_after_attack = false;
    var _hp = target.HP;
    var _knock_chance = math_round(100 + (3 * owner.AGL));
    var _cta = -math_round(2 * (owner.AGL + owner.PRC));
    var _target = target;
    
    with (_target)
        scr_temp_effect_update(other.object_index, id, "CTA", _cta, 1, 1, true);
    
    with (owner)
    {
        scr_skill_attack();
        
        with (_target)
        {
            with (scr_guiAnimation(choose(1236, 1239), 1, 1, 0))
                scr_set_lt();
        }
    }
    
    if (instance_exists(_target) && !_target.Knockback_Immunity && scr_chance_value(_knock_chance - _target.Knockback_Resistance))
    {
        with (owner)
        {
            if (object_is_ancestor(_target.object_index, o_unit))
            {
                scr_change_coordinat(_target.x, _target.y);
                scr_skill_call_buff(6102);
                scr_skill_call_buff(1663);
                
                if (isGround == -1)
                    other.destroy_after_hit = true;
            }
        }
        
        with (_target)
        {
            if (object_is_ancestor(object_index, o_unit))
                scr_change_coordinat(xx, yy);
        }
        
        with (o_player)
            event_user(5);
    }
    
    if (instance_exists(target) && instance_exists(owner))
    {
        with (target)
        {
            if (object_is_ancestor(object_index, o_unit) && !object_is_ancestor(object_index, o_Hive))
                scr_setside(other.owner);
        }
        
        with (owner)
            scr_setside(other.target);
    }
    
    event_user(0);
    attack_count++;
    scr_effect_create(6176, 1, target, owner);
    
    if (!destroy_after_hit)
    {
        var _next_enemy = -4;
        var _enemy_array = array_create(0);
        
        with (o_enemy)
        {
            if (scr_tile_distance(id, 5376) == 1 && state != "KO")
            {
                if (!object_is_ancestor(object_index, o_NPC) || is_player_enemy)
                    array_push(_enemy_array, id);
            }
        }
        
        var _size = array_length(_enemy_array);
        
        if (_size > 0)
        {
            _next_enemy = _enemy_array[0];
            
            for (var i = 1; i < _size; i++)
            {
                var _possible_enemy = _enemy_array[i];
                
                if (_possible_enemy.HP >= 1 && _possible_enemy.can_swap > _next_enemy.can_swap)
                    _next_enemy = _possible_enemy;
            }
        }
        
        if (_next_enemy)
            target = _next_enemy;
        else
            event_inherited();
    }
    else
    {
        event_inherited();
    }
}
else
{
    event_inherited();
}
