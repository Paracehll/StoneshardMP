var _guiMeeting = position_meeting(global.guiMouseX, global.guiMouseY, c_GUI) || scr_isInFog(mouse_x, mouse_y, false);
var interract = false;

with (o_player)
    interract = scr_can_interract(other.id, 1, 1);

if (!_guiMeeting && interract && !global.skill_activate && !instance_exists(o_skill_repair_item_master) && !instance_exists(o_open_book) && !scr_is_cutscene() && can_press())
{
    if (!is_execute)
        event_user(0);
}
