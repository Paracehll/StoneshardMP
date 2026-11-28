if (instance_exists(owner) && instance_exists(target) && !scr_instance_exists_in_list(5922, owner.buffs))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    var _turn = 1;
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 4;
    }
    else
    {
        if (turn_count == 1)
        {
            if (target != owner && instance_exists(target))
            {
                var _target = target;
                
                with (owner)
                {
                    with (scr_skill_hit(5340))
                        image_angle = point_direction(other.x, other.y, x, y);
                    
                    attack_type = "noWeapon";
                    scr_skill_attack("noWeapon");
                    scr_atr_calc_combat();
                    var _body;
                    
                    if (is_player())
                        _body = scr_body_get_weight();
                    else
                        _body = Armor_Type;
                    
                    if (_body == "Medium")
                    {
                        if (_target.is_take_stagged)
                            scr_temp_incr_atr("Cooldown_Reduction", -25, 2);
                    }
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
