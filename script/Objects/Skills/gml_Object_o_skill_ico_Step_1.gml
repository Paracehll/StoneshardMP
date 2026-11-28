if (guiVisible && in_focus && !select && !is_enemy_skill && is_open && !passive && !global.skill_activate && position_meeting(global.guiMouseX, global.guiMouseY, id) && keyboard_check_pressed(vk_anykey))
{
    switch (keyboard_key)
    {
        case ord("1"):
            scr_skill_fast_swap(child_skill, 0);
            break;
        
        case ord("2"):
            scr_skill_fast_swap(child_skill, 1);
            break;
        
        case ord("3"):
            scr_skill_fast_swap(child_skill, 2);
            break;
        
        case ord("4"):
            scr_skill_fast_swap(child_skill, 3);
            break;
        
        case ord("5"):
            scr_skill_fast_swap(child_skill, 4);
            break;
        
        case ord("6"):
            scr_skill_fast_swap(child_skill, 5);
            break;
        
        case ord("7"):
            scr_skill_fast_swap(child_skill, 6);
            break;
        
        case ord("8"):
            scr_skill_fast_swap(child_skill, 7);
            break;
        
        case ord("9"):
            scr_skill_fast_swap(child_skill, 8);
            break;
        
        case ord("0"):
            scr_skill_fast_swap(child_skill, 9);
            break;
    }
}
