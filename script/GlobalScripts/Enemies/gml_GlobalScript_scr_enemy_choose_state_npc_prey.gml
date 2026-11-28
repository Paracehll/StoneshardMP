function scr_enemy_choose_state_npc_prey()
{
    var _is_flee_enemy = -4;
    _is_flee_enemy = scr_nearest_not_self(enemy_array, false);
    target = _is_flee_enemy;
    
    switch (state)
    {
        case "idle":
        case "work":
        case "move_to_work":
        case "attack":
            if (_is_flee_enemy)
            {
                target = _is_flee_enemy;
                scr_stateFlee();
            }
            else
            {
                var _target = scr_enemy_find_ally_attack_state();
                
                if (_target)
                    scr_stateFlee();
            }
            
            break;
        
        case "flee":
            if (!_is_flee_enemy && !scr_villagePanicGet())
                state = "idle";
            
            break;
    }
    
    return state;
}
