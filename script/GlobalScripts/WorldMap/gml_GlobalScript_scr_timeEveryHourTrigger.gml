function scr_timeEveryHourTrigger()
{
    scr_weatherEveryHourUpdate();
    scr_smokeEveryHourUpdate();
    
    with (o_inv_food_parent)
        scr_consum_food_change();
    
    scr_psy_diet_every_hour();
    
    if (!instance_exists(o_sleepController) && !instance_exists(o_globalmapCutsceneCart))
    {
        scr_sleep_scale_change(1);
        scr_psy_change("MoraleRest", -0.07 * (1 + (0.05 * max(scr_atr("Sleep_Scale") - 12, 0))), "every_hour_wakefulness");
        scr_psy_change("SanityRest", -0.07 * (1 + (0.05 * max(scr_atr("Sleep_Scale") - 12, 0))), "every_hour_wakefulness");
    }
    
    scr_psy_change("MoraleDiet", -0.08 * (1 + (scr_atr("Hunger") / 100)) * (scr_passive_skill_is_open(2376) ? 0.8 : 1), "every_hour");
    scr_psy_change("SanityLifestyle", -0.04, "every_hour");
    var _dietDishTimePassed = scr_timeGetPassed(scr_psy_get("DietDishTime"), 2);
    
    if (_dietDishTimePassed >= 24)
        scr_psy_change("MoraleDiet", -0.04, "every_hour_dish_food");
    
    scr_psy_diet_recalc();
    
    with (o_inv_birds)
        scr_consum_food_change();
    
    with (o_inv_postal_pigeon)
        scr_consum_food_change();
    
    with (o_loot_postal_pigeon)
        scr_consum_food_change();
    
    with (c_food)
        scr_consum_food_change();
    
    with (o_inv_timer_consum)
    {
        var _timestamp = ds_map_find_value(data, "Timestamp");
        
        if (!__is_undefined(_timestamp))
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed > 0)
            {
                ds_map_set(data, "use_kd", max(0, ds_map_find_value(data, "use_kd") - _hoursPassed));
                _timestamp = scr_timeGetTimestamp();
                ds_map_replace(data, "Timestamp", _timestamp);
            }
        }
    }
    
    with (o_inv_etnarch_mask)
    {
        var _timestamp = ds_map_find_value(data, "Timestamp");
        
        if (!__is_undefined(_timestamp))
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed > 0)
            {
                ds_map_set(data, "use_kd", max(0, ds_map_find_value_ext(data, "use_kd", 0) - _hoursPassed));
                _timestamp = scr_timeGetTimestamp();
                ds_map_replace(data, "Timestamp", _timestamp);
            }
        }
    }
    
    if (!(0 || global.playerGridX == -4))
    {
        scr_caravanFollowerPerksExploringTimeDecrease();
        var _faction_array = ["GrandMagistrate", "RottenWillow"];
        
        for (var i = 0; i < array_length(_faction_array); i++)
        {
            var _fraction = _faction_array[i];
            var _crime_status = scr_globalFraction(_fraction, "Crime Status");
            
            if (_crime_status > 0)
            {
                var _daysPassed = scr_timeGetPassed(scr_globalFraction(_fraction, "Crime_Timestamp"), 3);
                
                if (_daysPassed > 0)
                {
                    _crime_status = _crime_status - _daysPassed;
                    scr_globalFractionSetCrime(_fraction, max(0, _crime_status), 0, 0);
                    scr_globalFraction(_fraction, "Crime_Timestamp", scr_timeGetTimestamp());
                }
            }
        }
        
        with (o_Brynn_Bell)
            timeCheck();
        
        with (o_inv_slot)
            scr_item_crime_pass();
    }
    
    if (!(0 || global.playerGridX == -4))
    {
        with (o_time_controller)
            event_user(3);
        
        scr_everyHourQuestTriggers();
        scr_settlementRestock();
        
        if (ds_map_find_value(global.timeDataMap, "hours") == 6)
        {
            scr_globaltile_situations_generate_main();
            scr_globaltile_situations_generate_economic();
            scr_globaltile_situations_validate(global.playerGridX, global.playerGridY);
            scr_globaltile_situations_discover(global.playerGridX, global.playerGridY);
            scr_globaltile_situations_daily();
        }
    }
}
