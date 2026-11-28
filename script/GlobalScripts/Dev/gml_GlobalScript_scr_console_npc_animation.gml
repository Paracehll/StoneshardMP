function scr_console_npc_animation(arg0 = undefined)
{
    if (global.npc_animation_mode)
    {
        global.npc_animation_mode = false;
        scr_console_output_list("Npc animation mode off", red);
    }
    else
    {
        global.npc_animation_mode = true;
        scr_console_output_list("Npc animation mode is ON", green);
    }
}
