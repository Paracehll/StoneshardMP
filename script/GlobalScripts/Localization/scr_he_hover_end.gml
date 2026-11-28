function scr_he_hover_end()
{
    if (variable_global_exists("he_hover") && instance_exists(global.he_hover))
        scr_hoverDestroy(global.he_hover);
    
    global.he_hover = -4;
    global.he_hover_owner = -4;
}
