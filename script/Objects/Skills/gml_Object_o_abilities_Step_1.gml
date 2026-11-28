if (!global.skill_select && !global.consoleEnabled && button != "")
{
    var but = ord(button);
    var second_panel = 0;
    
    if (but < 48 || but > 57)
    {
        second_panel = 1;
        but = (button == "!") ? 49 : but;
        but = (button == "@") ? 50 : but;
        but = (button == "#") ? 51 : but;
        but = (button == "$") ? 52 : but;
        but = (button == "%") ? 53 : but;
        but = (button == "^") ? 54 : but;
        but = (button == "&") ? 55 : but;
        but = (button == "*") ? 56 : but;
        but = (button == "(") ? 57 : but;
        but = (button == ")") ? 48 : but;
    }
    
    if (keyboard_check_pressed(but) && !position_meeting(global.guiMouseX, global.guiMouseY, o_skill_ico) && global.skill_can_cast && !second_panel ^ keyboard_check(vk_shift))
    {
        if (is_utility && on_panel)
        {
            scr_guiInteractiveEventPerform(id, 4);
            is_action = true;
        }
        else if (is_allow_actions() && o_player.end_turn)
        {
            if (global.skill_activate)
            {
                with (o_player)
                    lock_movement = false;
            }
            
            if (is_activate)
            {
                scr_guiInteractiveEventPerform(id, 23);
            }
            else
            {
                scr_guiInteractiveEventPerform(id, 23);
                scr_guiInteractiveEventPerform(id, 4);
            }
        }
    }
}
