function scr_enemy_choose_state_animals_prey()
{
    var _is_flee_enemy = -4;
    _is_flee_enemy = scr_nearest_not_self(flee_array, true);
    
    switch (state)
    {
        case "idle":
            if (alarmPercent > 10)
            {
                if (!target && instance_exists(o_player))
                    target = o_player.id;
                
                scr_stateFlee();
            }
            else if (_is_flee_enemy)
            {
                target = _is_flee_enemy;
                scr_stateFlee();
            }
            
            break;
        
        case "flee":
            if (alarmPercent < 10)
                state = "idle";
            
            break;
    }
    
    return state;
}
