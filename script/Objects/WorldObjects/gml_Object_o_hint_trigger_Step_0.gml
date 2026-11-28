if (place_meeting(x, y, o_player))
{
    scr_hintCreate(50, global.cameraHeight / 2, hint, 1, -4, 0, 0, 1, true, (hint == "save") ? 118 : -4);
    instance_destroy();
}
