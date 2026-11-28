event_inherited();
depth = -y + 30;
scr_steam_achivment("Bela_Lugosi_is_Dead");
scr_quest_next_target("Escape the Dungeon");

if (instance_number(o_p_acrhonBossFoodCorpse) == 8)
    scr_steam_achivment("Eternal_Hunger");

upper = -4;
stoneshard_is_dropped = false;
dialogue_is_done = false;
audio_sound_gain(o_music_controller.battle_music, 0, 2500);
alarm[0] = 1;
image_speed = 1;

with (instance_create_depth(x, y, 0, o_archon_corpse_upper))
{
    other.upper = id;
    audio_play_sound(snd_prologue_boss_death, 4, 0);
}

scr_cutscene_start();
scr_camera_set_target(id);
