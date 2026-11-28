if (!is_execute)
{
    with (owner)
    {
        if (object_index == o_proselyte_yagram)
        {
            spr = __asset_get_index(sprite_get_name(default_sprite) + "_slam");
            sprite_index = spr;
            image_index = 0;
            image_speed = 1;
            is_life = false;
            scr_audio_play_at(37);
            scr_onUnitEffectSpritePlayOnce(rage_target_effect_id, 16740);
        }
    }
}

event_inherited();
