if (room == r_p_CorruptedChurch)
    exit;

var _prev_state = is_battle;

if (!instance_exists(o_player))
    exit;

is_battle = false;
var _count = scr_getAgredMobsCount();

if (instance_exists(o_BlackTablet_ritual_controller))
{
    with (o_BlackTablet_ritual_controller)
    {
        if (alarm[0] != -1 && (scr_npc_lines_black_tablet_is_enemy_present() || scr_globaltile_get("blacktablet_spawn_wave") < max_waves))
            _count = 2;
    }
}

if (_count)
{
    if (_count > 1 || _prev_state)
        is_battle = true;
}

if (instance_exists(o_ancientTroll))
{
    if ((o_ancientTroll.state == "attack" || o_ancientTroll.state == "move_to_start") && !scr_is_cutscene())
        is_battle = true;
    
    if (!audio_is_playing(snd_troll_battle_loop))
    {
        battle_music = audio_play_sound(snd_troll_battle_loop, 2, 1);
        audio_sound_gain(battle_music, 0, 0);
    }
}
else if (instance_exists(o_manticore))
{
    if (o_manticore.state == "attack" && !scr_is_cutscene())
        is_battle = true;
    
    if (!audio_is_playing(snd_boss3_combat_loop))
    {
        battle_music = audio_play_sound(snd_boss3_combat_loop, 2, 1);
        audio_sound_gain(battle_music, 0, 0);
    }
}
else if (!audio_is_playing(battle_theme))
{
    battle_music = audio_play_sound(battle_theme, 5, 1);
    audio_sound_gain(battle_music, 0, 0);
}

if (is_battle)
{
    if (_prev_state == false && is_play_add_sound)
    {
        if (audio_sound_get_gain(battle_music) == 0)
            audio_sound_set_track_position(battle_music, 0);
        
        audio_sound_gain(battle_music, 1, 7000);
        audio_sound_gain(main_snd, 0, 2500);
        is_play_add_sound = false;
        audio_stop_sound(global.inst_snd);
        audio_stop_sound(global.choir_snd);
    }
}
else if (_prev_state == true)
{
    audio_sound_gain(battle_music, 0, 4000);
    audio_sound_gain(main_snd, 1, 5000);
    is_play_add_sound = true;
}
