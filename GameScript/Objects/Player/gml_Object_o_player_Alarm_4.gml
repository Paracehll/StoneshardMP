last_skill = -4;

if (global.contrattack)
{
    alarm[4] = 1;
    exit;
}

var _size = ds_list_size(enemylist);
var _spell_exist = scr_is_turn_blockers_exists();

if (enemy_iteration < _size && instance_exists(o_enemy))
{
    alarm[4] = 1;
    
    if (turn_available && !_spell_exist)
    {
        var _cutscene = scr_is_cutscene(true);
        
        repeat (_size)
        {
            var _enemy = ds_list_find_value(enemylist, enemy_iteration);
            
            if (!__is_undefined(_enemy) && instance_exists(_enemy))
            {
                if (!is_surrender && HP < (max_hp * 0.35))
                {
                    scr_player_surrender();
                    
                    if (is_surrender)
                        exit;
                }
                
                with (_enemy)
                    scr_unitTurnEvents(_cutscene);
                
                enemy_iteration++;
                lock_movement = true;
                
                if (instance_exists(_enemy) && (_enemy.visible || in_battle))
                {
                    if (_enemy.is_use_skill)
                    {
                        alarm[4] = 2;
                        break;
                    }
                    else if (alarm[4] > 4)
                    {
                        break;
                    }
                }
                
                alarm[4] = 1;
            }
            else
            {
                ds_list_delete(enemylist, enemy_iteration);
            }
        }
    }
}
else if (turn_available && !_spell_exist)
{
    scr_unitTurnBreak();
}
else
{
    alarm[4] = 1;
}
