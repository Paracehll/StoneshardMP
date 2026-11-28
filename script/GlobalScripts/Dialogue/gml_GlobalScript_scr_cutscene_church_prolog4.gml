function scr_cutscene_church_prolog4()
{
    with (o_churchorb_1)
        instance_destroy();
    
    with (o_churchorb_2)
        instance_destroy();
    
    with (o_churchorb_full)
        instance_destroy();
    
    with (o_screenshake)
        alarm[1] = 6 * room_speed;
    
    with (o_phantomwall)
        instance_destroy();
    
    with (o_player)
        scr_setside(3879);
    
    scr_quest_next_target("Escape the Dungeon");
    
    with (o_vampire_archont)
    {
        HP = 0;
        scr_cutscene_start();
        
        with (instance_create_depth(x, y, 0, o_vampire_archont_beast_birth))
        {
            scr_setside(5376);
            audio_sound_gain(o_music_controller.battle_music, 0.4, 1000);
            audio_play_sound(snd_prologue_boss_rebitrh, 1, 0);
            sprite_index = s_proselyte_archon_rebirth;
            creating_unit = 3876;
            block_disable_frame = image_number;
            is_check = 0;
            scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
            scr_collision_clear(o_controller.newgrid, x / 26, (y / 26) + 1);
            scr_collision_clear(o_controller.newgrid, (x / 26) + 1, y / 26);
            scr_collision_clear(o_controller.newgrid, (x / 26) - 1, y / 26);
            scr_collision_clear(o_controller.newgrid, (x / 26) + 1, (y / 26) + 1);
            scr_collision_clear(o_controller.newgrid, (x / 26) - 1, (y / 26) + 1);
            scr_collision_clear(o_controller.newgrid, (x / 26) + 2, y / 26);
            scr_collision_clear(o_controller.newgrid, (x / 26) - 2, y / 26);
        }
    }
}
