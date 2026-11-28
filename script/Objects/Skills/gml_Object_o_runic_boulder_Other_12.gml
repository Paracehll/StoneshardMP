event_inherited();

if (instance_exists(owner))
{
    var _is_player = is_player(owner);
    var _is_visible = is_visible();
    
    if (!_is_player)
        _is_visible = scr_enemy_vision_check(id, owner);
    
    if (owner.MP < 1)
    {
        last_attacker = -4;
        event_user(3);
    }
    else if (_is_visible)
    {
        var buff = scr_instance_exists_in_list(6097, owner.buffs);
        
        if (!buff)
            scr_effect_create(6097, 1, owner, owner);
        
        if (scr_passive_skill_is_open(6541, owner) && scr_tile_distance(id, owner) == 1)
        {
            var _boulder_count = 1;
            
            with (object_index)
            {
                if (id != other.id && owner == other.owner)
                {
                    if (is_visible() || (scr_tile_distance(id, owner) < owner.VSN && !_is_player))
                        _boulder_count++;
                }
            }
            
            if (scr_temp_effect_count(object_index, owner, "Damage_Received") < _boulder_count)
            {
                scr_temp_incr_atr("Damage_Received", -5, 1, owner, owner, 1, 1, object_index);
                scr_temp_incr_atr("Backfire_Damage_Change", -5, 1, owner, owner, 1, 1, object_index);
            }
        }
    }
    else
    {
        with (o_b_runic_power)
            event_user(0);
        
        last_attacker = -4;
        event_user(3);
    }
}
else
{
    event_user(3);
}
