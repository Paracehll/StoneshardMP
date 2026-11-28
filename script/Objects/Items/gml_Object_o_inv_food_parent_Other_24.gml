if (ds_list_find_index(category, "dish") != -1 || ds_list_find_index(category, "pastry") != -1)
{
    scr_psy_set("DietDishTime", scr_timeGetTimestamp(), "diet_dish_time_reset");
    scr_psy_set("DietDishAccum", 0.1, "diet_dish_accum_reset");
}

if (Diet == 1)
{
    scr_psy_diet_data_add(object_get_name(object_index), scr_timeGetTimestamp());
    scr_psy_diet_recalc();
}

if (ds_list_find_index(category, "beverage") >= 0)
{
    with (o_player)
        scr_guiAnimation(1996, 1, 1, false, false);
    
    audio_play_sound(choose(snd_water_burden_drink, snd_water_burden_drink_2, snd_water_burden_drink_3, snd_water_burden_drink_4), 3, 0);
}
else
{
    with (o_player)
        scr_guiAnimation(2002, 1, 1, false, false);
    
    audio_play_sound(choose(snd_gui_eat_food, snd_gui_eat_food_2), 3, 0);
}

event_inherited();
scr_characterStatsUpdateAdd("usedFood", 1);
scr_characterStatsTypesUse("usedFoodTypes", "usedFoodTypes");

with (o_player)
    scr_noise_produce(scr_noise_food(), grid_x, grid_y);

with (o_craftingMenu)
    event_user(3);
