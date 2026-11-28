function scr_he_hud(arg0, arg1)
{
    if (gml_Script_scr_he_mode() != 0)
        return false;
    
    return gml_Script_scr_he_decorate(arg0, arg1, true);
}
