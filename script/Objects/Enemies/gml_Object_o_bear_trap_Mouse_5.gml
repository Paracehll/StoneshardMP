event_inherited();

if (posgridTileIsFree)
{
    if (!is_broken)
    {
        if (is_allow_actions() && is_disarm)
            scr_create_context_menu("Take_Trap", "Set_Trap");
    }
}
