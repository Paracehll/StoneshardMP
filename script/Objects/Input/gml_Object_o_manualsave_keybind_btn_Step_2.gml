if (visible && active)
{
    if (keyboard_check_pressed(vk_anykey))
    {
        if (keyboard_check_pressed(vk_escape))
        {
            if (is_secondary)
            {
                global.manualSaveToggleKey2 = -1;
                ini_open("manualsave.ini");
                ini_write_real("settings", "toggleKey2", -1);
                ini_close();
            }
        }
        else
        {
            var _kk = scr_controlActionKeyValidate(keyboard_key);
            
            if (is_secondary)
            {
                global.manualSaveToggleKey2 = _kk;
                ini_open("manualsave.ini");
                ini_write_real("settings", "toggleKey2", _kk);
                ini_close();
            }
            else
            {
                global.manualSaveToggleKey = _kk;
                ini_open("manualsave.ini");
                ini_write_real("settings", "toggleKey", _kk);
                ini_close();
            }
        }
        
        active = false;
    }
    else if (mouse_check_button_pressed(mb_left) || mouse_check_button_pressed(mb_right))
    {
        active = false;
    }
}
