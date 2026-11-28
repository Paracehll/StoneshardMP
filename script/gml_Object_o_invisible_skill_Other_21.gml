global.skill_activate = false;

with (o_inv_slot)
    can_pick = true;

with (o_player)
    lock_movement = false;

scr_escapeButtonListRemove();

if (play_cancel_sound)
    audio_play_sound(snd_mouse_unclick_skill, 3, 0);
