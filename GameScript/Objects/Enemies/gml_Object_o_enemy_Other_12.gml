if (HP < 1)
    exit;

if (!instance_exists(target))
    exit;

pathTargetTile = scr_enemy_find_target_tile_new(false);
var _max_point = global.__attackBasePriority;
var _action = "attack";
var _target = -4;
var _consum = -4;
var _points = 0;
_max_point += scr_skill_attack_buff_validate(id, -4);

if (isFakeMob)
    _max_point = 999;

if (ds_list_empty(lock_skills))
{
    var _count = ds_list_size(consum_list);
    
    for (var i = 0; i < _count; i++)
    {
        var _is_choosed = false;
        var _consum_name = object_get_name(ds_list_find_value(consum_list, i).object_index);
        _points = scr_enemy_consum_get_priority(ds_list_find_value(consum_list, i), pathTargetTile);
        
        if (_points >= _max_point)
        {
            _max_point = _points;
            _action = ds_list_find_value(consum_list, i);
            _is_choosed = true;
        }
    }
}

scr_enemy_AI_skill_state_reset();
var _length = array_length(skill_active_set);

for (var i = 0; i < _length; i++)
{
    skill = skill_active_set[i];
    
    if (scr_get_value_Dmap(skill, "Class") != 0)
    {
        var _priority = scr_skill_get_priority_new(skill);
        var _points_extra = scr_skill_extra_validate(skill, id, skill_target);
        _priority += scr_skill_attack_buff_validate(id, skill);
        _priority += _points_extra;
        _points = _priority;
        var _use_or_not = scr_use_skill_or_not(skill, skill_target);
        
        if (_use_or_not)
        {
            if (_points >= _max_point)
            {
                var _is_choose = true;
                
                if (_points == _max_point)
                {
                    if (_max_point == 1 && _action == "attack")
                        _is_choose = false;
                    else
                        _is_choose = choose(true, false);
                }
                
                if (_is_choose)
                {
                    _max_point = _points;
                    _target = skill_target;
                    _action = skill;
                    scr_enemy_AI_skill_state_save();
                }
            }
        }
    }
    
    skill_target = -4;
}

scr_enemy_AI_skill_state_load();

if (_action != "attack")
{
    if (!is_shoot)
    {
        skill_target = _target;
    }
    else if (ammoCount <= 0)
    {
        _action = "attack";
        skill_target = -4;
    }
    else
    {
        skill_target = _target;
    }
}

is_take_stagged = false;
is_take_stun = false;
is_take_daze = false;

if (is_shoot && isGround != -1)
{
    var _distance_check = scr_tile_distance(id, target) <= 1;
    var _action_force = true;
    
    if (ammoCount <= 0 || (_distance_check && _action == "attack"))
    {
        if (ds_list_empty(lock_items))
            scr_enemyArcherChangeToMelee();
    }
    else
    {
        if (_distance_check && scr_enemy_tile_priority(id, x, y) >= 0)
            _action_force = true;
        else
            _action_force = !scr_enemy_turn(false, pathTargetTile);
        
        if (_action_force)
        {
            if (isFakeMob)
            {
                scr_fakeEnemyDestroy(false, false);
            }
            else if (_action != "attack")
            {
                skill = _action;
                event_user(1);
            }
            else
            {
                scr_enemy_hit();
            }
        }
    }
}
else if (_action == "attack" && !is_shoot && isGround != -1 && ammoCount > 0 && scr_tile_distance(id, target) > 2 && scr_IsEnemyCanSwitchToArcher())
{
    scr_enemyArcherChangeToRange();
}
else if (_action != "attack")
{
    skill = _action;
    event_user(1);
}
else if (!scr_enemy_turn(false, pathTargetTile))
{
    if (isFakeMob)
        scr_fakeEnemyDestroy(false, true);
    else
        scr_enemy_hit();
}
