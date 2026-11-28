if (image_index == 0)
{
    if (instance_exists(o_inv_rope))
    {
        image_index = 1;
        scr_item_destroy(instance_find(o_inv_rope, 0));
        audio_play_sound(snd_skill_craft, 4, false);
    }
    else
    {
        scr_random_speech("examine_well", 100, 5376, true);
    }
}
else
{
    target = 410;
    position_tag = "OrderPrisonCellar";
    audio_play_sound(snd_rope_climb_1, 4, false);
    event_perform_object(o_preset_transition, ev_other, ev_user0);
}
