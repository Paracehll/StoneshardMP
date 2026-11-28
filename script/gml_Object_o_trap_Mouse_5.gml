if (is_allow_actions() || instance_exists(o_gui_context))
{
    if ((!is_disarm && image_index == 0) && visible)
        scr_create_context_menu("Disarm", "Use_Tinker_Trap", "Avoid");
}
