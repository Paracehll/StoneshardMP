if (is_allow_actions())
{
    if (!collision_point(global.guiMouseX, global.guiMouseY, c_GUI, 0, 0))
        scr_create_context_menu("Load_Ammo", "Talk", "Rest", "Atack_Mode", "Toggle_Visor");
}
