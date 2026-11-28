default_sprite = 8328;
event_inherited();

if (is_full_destroy)
{
    scr_psy_change("MoraleSituational", 50, "ancient_troll_death");
    
    with (o_ancientTroll_dead)
    {
        image_xscale = other.image_xscale;
        name = other.name;
    }
    
    scr_perkTriggerCall(UnknownEnum.Value_6, id);
    scr_animation_blocker_delete();
    scr_quest_set_progress("TrollHunt", "TrollHunt_KillTroll", 1);
    scr_quest_set_progress("TrollHunt", "TrollHunt_GetReward", 0);
    scr_audio_play_at(2102, 780);
    audio_sound_gain(snd_troll_battle_loop, 0, 3000);
    
    with (instance_create_depth(x, y, 0, o_audio_stopper))
        snd = 805;
    
    with (o_Doors_all_big)
        image_xscale = 1;
    
    with (o_controller)
        is_quest_place = false;
    
    if (is_player(last_attacker) && instance_exists(o_inv_shovel))
    {
        if (o_inv_shovel.equipped)
            scr_steam_achivment("Shovel_Knight");
    }
    
    scr_characterStatsUpdateAdd("killsBosses", 1);
    scr_dialogue_complete("troll_check", true);
}

scr_enemy_poly_cell_clear();

enum UnknownEnum
{
    Value_6 = 6
}
