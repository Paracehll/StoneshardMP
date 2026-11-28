if (instance_exists(o_invisible_skill))
    exit;

if (instance_exists(o_character_panel))
    scr_characterMenuClose();
else
    scr_characterMenuOpen();

if (global.centerCamera)
    scr_camera_set_target(5376, false);
