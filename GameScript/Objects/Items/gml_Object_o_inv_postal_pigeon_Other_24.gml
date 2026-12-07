if (call_from_context || (!pigeon_check_enemy() && instance_exists(o_biome_controller) && !scr_caravanCooldownExists() && scr_caravanPositionGetDistance() > 0 && !scr_dialogue_check_caravan_travel_blockers(false)))
{
    var _flewSound = choose(1936, 1937, 1938, 1939, 1940);
    var _flewSoundPitch = random_range(0.9, 1.1);
    
    with (instance_create_depth(o_player.x + 5, o_player.y - 10, 0, o_bird_fake))
    {
        scr_animation_blocker_create();
        var _snd_flew = scr_audio_play_at(_flewSound, 520);
        audio_sound_pitch(_snd_flew, _flewSoundPitch);
        sprite_index = s_pigeonpostal_fly;
        spriteShadow = 9785;
        direction = (o_player.image_xscale == 1) ? 150 : 44;
        open_caravan = true;
        
        with (o_player)
        {
            ds_list_add(lock_items, true);
            lock_movement = true;
        }
    }
    
    scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
    
    with (o_inventory)
        event_user(2);
    
    scr_characterMenuClose(true);
}
