if (instance_exists(o_player))
{
    if (!globalKD)
    {
        if (is_battle)
        {
            if (state != "attack")
                scr_stateAttack();
            
            scr_stop_player(true);
            var lKD = 3;
            globalKD = 1;
            
            if (instance_exists(o_statueofcontemplation))
            {
                if (!healKD)
                {
                    skill = "Unholy_Ritual";
                    scr_set_kd(skill, "KD", lKD);
                    event_user(2);
                    healKD = lKD;
                    
                    if (instance_exists(o_church_zombie))
                    {
                        scr_skill_set_animation(7694, "heal", 1);
                        
                        with (o_statueofcontemplation)
                            instance_create_depth(507, 361, 0, o_church_healstart);
                    }
                }
                else
                {
                    healKD--;
                }
                
                if (!ressurectionKD)
                {
                    ressurectionKD = lKD;
                    skill = "Summon_Zombie";
                    scr_set_kd(skill, "KD", lKD);
                    event_user(2);
                    
                    repeat (10)
                    {
                        var xx = scr_round_cell(choose(245, 555)) + 13;
                        var yy = scr_round_cell(427) + 13;
                        
                        if (!collision_circle(xx + 13, yy + 13, 10, o_unit, 0, 0))
                        {
                            with (o_statueofcontemplation)
                                instance_create_depth(503, 341, 0, o_church_zombiecast);
                            
                            scr_skill_set_animation(7694, "zombie", 1);
                            
                            with (scr_enemy_summon(xx, yy))
                                block_disable_frame = 10;
                            
                            break;
                        }
                    }
                }
                else
                {
                    ressurectionKD--;
                }
            }
            
            if (!instance_exists(o_statueofsacrifice_destr))
            {
                if (!laserKD)
                {
                    skill = "Blood_Clot";
                    scr_set_kd(skill, "KD", lKD);
                    scr_skill_set_animation(7694, "laser", 0);
                    laserKD = lKD;
                    event_user(2);
                    
                    with (o_laser_emitter)
                    {
                        image_speed = 1;
                        scr_guiAnimation_ext(x, y, 12094, 1, 1, 0, 16777215, false);
                        scr_audio_play_at(1906);
                    }
                }
                else
                {
                    laserKD--;
                }
                
                if (!bonelakeKD)
                {
                    scr_skill_set_animation(7694, "bloodpool", 1);
                    bonelakeKD = lKD;
                    skill = "Blood_Puddle";
                    scr_set_kd(skill, "KD", lKD);
                    event_user(2);
                    
                    with (o_statueofsacrifice)
                    {
                        with (scr_guiAnimation_ext(325, 356, 12097, 1, 1, 0, 16777215, false))
                        {
                            scr_audio_play_at(1900);
                            depth_update = false;
                            position_update = false;
                            depth = other.depth - 10;
                        }
                    }
                    
                    with (instance_create_depth(x, y, 0, o_bloodlake_mark_archont_create))
                    {
                        alarm[0] = 60;
                        owner = other.id;
                    }
                }
                else
                {
                    bonelakeKD--;
                }
            }
        }
    }
    else
    {
        globalKD--;
    }
}

scr_map_kd_decrease();
