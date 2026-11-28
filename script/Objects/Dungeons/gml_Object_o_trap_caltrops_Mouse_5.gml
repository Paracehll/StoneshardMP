if (is_allow_actions())
{
    if ((!is_disarm && image_index == 0) && visible)
        scr_create_context_menu("Take_Trap");
}
