if (instance_exists(o_invisible_skill) || !global.skill_can_cast)
    exit;

if (click_snd == -4)
    audio_play_sound(snd_ui_ingame_push_button_st, 4, 0);

with (o_skill_fast_panel)
{
    num = -1;
    event_user(0);
}
