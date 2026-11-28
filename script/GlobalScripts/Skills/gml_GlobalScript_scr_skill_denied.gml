function scr_skill_denied()
{
    if (!position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    
    if (lock_movement)
    {
        with (o_player)
            lock_movement = false;
    }
}
