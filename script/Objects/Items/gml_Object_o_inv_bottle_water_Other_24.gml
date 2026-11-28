if (charge > 0)
{
    scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
    scr_consum_use();
    
    with (o_player)
        scr_guiAnimation(1996, 1, 1, 0, false);
    
    audio_play_sound(choose(snd_water_burden_drink, snd_water_burden_drink_2, snd_water_burden_drink_3, snd_water_burden_drink_4), 3, 0);
    charge--;
    ds_map_replace(data, "charge", charge);
    sh_diss = 200;
    scr_allturn();
    scr_characterStatsConsumUse();
    
    with (o_player)
        scr_noise_produce(scr_noise_food(), grid_x, grid_y);
}

if (charge == 0)
    scr_inventory_change_item(dishes_object);

scr_skill_call_buff(2871, 5376);
