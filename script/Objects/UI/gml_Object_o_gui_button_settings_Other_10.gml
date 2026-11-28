if (instance_exists(o_animation_blocker) || instance_exists(o_enemy_birth) || instance_exists(o_invisible_skill) || scr_unitTurnGetTime())
    exit;

with (o_player)
{
    if (in_battle && (is_moving || o_floor_target.alarm[2]))
        exit;
}

if (!actionKeyPressed)
{
    if (instance_exists(o_db_crowbar))
    {
        with (o_db_crowbar)
            event_user(6);
        
        exit;
    }
    
    if (scr_rest_disable(5376))
        exit;
    
    scr_guiCreateContainer(global.guiBaseContainerVisible, 6772);
}
