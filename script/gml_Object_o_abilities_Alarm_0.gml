if (!global.skill_activate)
{
    if (pressed)
    {
        if (can_pick)
        {
            if (!instance_exists(o_gui_no_click))
            {
                if (!scr_is_cutscene())
                {
                    depth = -12900;
                    select = true;
                    global.skill_select = true;
                    hoverID = scr_hoverDestroy(hoverID, false);
                    scr_guiPositionOffsetUpdate(id, global.guiMouseX - x, global.guiMouseY - y);
                    audio_play_sound(snd_gui_drag_ico, 3, 0);
                }
            }
        }
    }
}
