if (global.skill_activate || position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
    exit;

if (visible && is_allow_actions())
{
    with (o_floor_target)
        alarm[2] = 1;
    
    scr_takeTrap();
}
