if (instance_exists(o_player) && point_distance(x, y, o_player.x, o_player.y) <= 35)
{
    if (!position_meeting(global.guiMouseX, global.guiMouseY, c_GUI) && can_press() && is_allow_actions() && !scr_is_cutscene())
    {
        event_user(0);
        instance_destroy();
    }
}
