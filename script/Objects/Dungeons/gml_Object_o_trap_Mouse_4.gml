if (global.skill_activate || position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
    exit;

if (can_disarm)
{
    if (instance_exists(o_floor_target) && visible)
    {
        if (o_floor_target.can_move)
        {
            if (scr_can_interract(5376, 1, 0))
            {
                if (is_allow_actions())
                {
                    if ((!is_disarm && image_index == 0) && scr_interact_with_player_simple())
                    {
                        inside_preditor = true;
                        event_user(5);
                    }
                }
            }
            else if (!is_disarm)
            {
                with (o_floor_target)
                    alarm[2] = 1;
                
                inside_preditor = true;
                interract_event = 5;
                scr_delay_move_grid();
            }
        }
    }
}
else
{
    can_disarm = true;
}
