if (!global.skill_activate)
{
    if (is_visible() && visible)
    {
        if (!collision_point(global.guiMouseX, global.guiMouseY, c_GUI, 0, 0))
        {
            if (is_allow_actions())
            {
                if (global.skill_test)
                    scr_create_context_menu("Test_Skill");
                else
                    scr_create_context_menu("Attack", "Explore", "Change_Dummy", "Move_Dummy", "Destroy_Entity");
            }
        }
    }
}
