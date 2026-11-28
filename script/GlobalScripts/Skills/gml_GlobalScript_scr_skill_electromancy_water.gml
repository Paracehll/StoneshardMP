function scr_skill_electromancy_water(arg0, arg1 = 0, arg2 = name)
{
    if (instance_exists(arg0))
    {
        if (arg0.isGround == 0)
        {
            if (arg1 == 0)
                arg1 = max(1, (arg0.Backfire_Damage * 0.5 * MPcost) / 100);
            
            for (var i = -1; i <= 1; i++)
            {
                for (var j = -1; j <= 1; j++)
                {
                    var _x = arg0.x + (i * 26);
                    var _y = arg0.y + (j * 26);
                    
                    with (instance_create_depth(_x, _y, depth, o_damage_dealer))
                    {
                        target = scr_instance_find(_x, _y);
                        name = arg2;
                        scr_damage_transfer(id, "Shock_Damage", arg1);
                        
                        with (instance_create_depth(_x, _y, -y - 12, o_ballighting_impact))
                            owner = other.id;
                        
                        event_user(0);
                    }
                }
            }
        }
    }
    else
    {
        var _target_x = scr_round_cell(x) + 13;
        var _target_y = scr_round_cell(y) + 13;
        
        if (scr_is_ground(_target_x, _target_y) != 1)
        {
            for (var i = -1; i <= 1; i++)
            {
                for (var j = -1; j <= 1; j++)
                {
                    if (i == 0 && j == 0)
                        continue;
                    
                    var _x = _target_x + (i * 26);
                    var _y = _target_y + (j * 26);
                    
                    with (instance_create_depth(_x, _y, depth, o_damage_dealer))
                    {
                        name = arg2;
                        target = scr_instance_find(_x, _y);
                        scr_damage_transfer(id, "Shock_Damage", arg1);
                        
                        with (instance_create_depth(_x, _y, -y - 12, o_ballighting_impact))
                        {
                            owner = other.id;
                            image_alpha = 1;
                        }
                        
                        alarm[0] = room_speed / 2;
                    }
                }
            }
        }
    }
}
