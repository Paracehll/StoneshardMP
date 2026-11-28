if (instance_exists(o_player))
{
    if (!global.skill_activate)
    {
        if (visible && is_visible())
        {
            if (!scr_isInFog(grid_x, grid_y))
            {
                if (!scr_is_cutscene())
                {
                    if (is_allow_actions())
                    {
                        if (can_press_gui())
                        {
                            if (!instance_exists(o_trade_inventory) && !instance_exists(o_stash_inventory))
                            {
                                if (state == "KO")
                                {
                                    scr_create_context_menu("Explore");
                                }
                                else if (is_neutral)
                                {
                                    if (scr_npc_get_global_info("is_quest"))
                                        scr_create_context_menu("Dialog", "Explore", "Swap", "Attack");
                                    else
                                        scr_create_context_menu("Surrender", "Dialog", "Trade", "Swap", "Explore", "Attack");
                                }
                                else
                                {
                                    scr_create_context_menu("Surrender", "Attack", "Explore");
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
