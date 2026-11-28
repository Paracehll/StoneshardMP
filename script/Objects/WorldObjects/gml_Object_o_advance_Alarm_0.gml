if (instance_exists(owner) && instance_exists(target))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 2;
    }
    else
    {
        scr_skill_call_passive(6435, owner);
        scr_skill_call_buff(6064, owner);
        
        if (turn_count == 1)
        {
            var _bleed_res = 1.5 * owner.AGL;
            var _damage_rec = owner.PRC;
            var _target = target;
            var _object_index = object_index;
            
            with (owner)
            {
                var hit = scr_skill_attack("sword");
                scr_hit_deformation(other.target, 5672);
                
                if (hit && is_deal_damage)
                {
                    scr_temp_effect_update(_object_index, _target, "Bleeding_Resistance", -_bleed_res, 5, 1);
                    scr_temp_effect_update(_object_index, _target, "Damage_Received", _damage_rec, 5, 1);
                }
            }
        }
        
        if (is_player(owner))
        {
            with (o_player)
                event_user(5);
            
            with (o_fogrender)
                event_user(2);
        }
        
        event_inherited();
    }
}
else
{
    event_inherited();
}
