if (variable_global_exists("tl_menu_hotkey") && is_string(global.tl_menu_hotkey) && global.tl_menu_hotkey != tl_hotkey_name)
{
    tl_hotkey_name = global.tl_menu_hotkey;
    var keyDigits = string_digits(tl_hotkey_name);
    var keyNum = (keyDigits == "") ? 0 : real(keyDigits);
    
    if (string_char_at(tl_hotkey_name, 1) == "F" && keyNum >= 1 && keyNum <= 12)
        tl_hotkey = (112 + keyNum) - 1;
}

if (variable_global_exists("tl_menu_restock_notice"))
    tl_restock_notice = global.tl_menu_restock_notice != 0;

var canUse = false;

if (variable_global_exists("playerGridX") && variable_global_exists("consoleEnabled") && variable_global_exists("timeDataMap") && instance_exists(o_player))
    canUse = global.playerGridX != -4 && is_real(global.timeDataMap) && global.timeDataMap >= 0 && ds_exists(global.timeDataMap, ds_type_map);

var tlLang = scr_tl_lang();

if (tlLang != tl_lang)
{
    tl_lang = tlLang;
    
    if (is_real(tl_buyer_cache) && tl_buyer_cache >= 0 && ds_exists(tl_buyer_cache, ds_type_map))
        ds_map_clear(tl_buyer_cache);
    
    tl_refresh = 0;
}

if (keyboard_check_pressed(tl_hotkey))
{
    if (tl_open)
    {
        tl_open = false;
        tl_focus = false;
        global.consoleEnabled = tl_prev_console;
    }
    else if (canUse && !global.consoleEnabled)
    {
        tl_open = true;
        tl_prev_console = global.consoleEnabled;
        tl_focus = false;
        tl_scroll = 0;
        tl_refresh = 0;
        tl_scan = 0;
        ds_map_clear(tl_done);
        ds_map_clear(tl_tries);
        var commCount = min(array_length(tl_comms), array_length(tl_comm_names));
        
        for (var c = 0; c < commCount; c++)
            tl_comm_names[c] = scr_tl_t("comm_" + tl_comms[c]);
        
        var catCount = min(array_length(tl_cats), array_length(tl_cat_names));
        
        for (var cc = 0; cc < catCount; cc++)
        {
            var catKey = tl_cats[cc];
            tl_cat_names[cc] = scr_tl_game_term(string_upper(string_char_at(catKey, 1)) + string_delete(catKey, 1, 1) + "_BP", "cat_" + catKey);
        }
    }
}

if (tl_open && !canUse)
{
    tl_open = false;
    tl_focus = false;
    global.consoleEnabled = tl_prev_console;
}

if (room != tl_last_room)
{
    ds_map_clear(tl_done);
    ds_map_clear(tl_tries);
    tl_last_room = room;
    tl_scan = 60;
}

tl_scan -= 1;

if (tl_scan <= 0)
{
    tl_scan = 120;
    
    if (canUse)
    {
        var npcCount = instance_number(o_NPC);
        
        for (var i = 0; i < npcCount; i++)
        {
            var npc = instance_find(o_NPC, i);
            
            if (!ds_map_exists(tl_done, npc))
            {
                var tries = ds_map_find_value_ext(tl_tries, npc, 0) + 1;
                ds_map_replace(tl_tries, npc, tries);
                
                if (scr_tl_snapshot(npc) || tries >= 5)
                {
                    ds_map_add(tl_done, npc, 1);
                    tl_hover_stamp = -1;
                }
            }
        }
    }
}

if (!canUse)
{
    tl_restock_primed = false;
    tl_restock_timer = 300;
}
else if (tl_restock_notice)
{
    tl_restock_timer -= 1;
    
    if (tl_restock_timer <= 0)
    {
        tl_restock_timer = 300;
        var restockNow = scr_timeGetTimestamp();
        
        if (!tl_restock_primed || restockNow < tl_restock_stamp)
        {
            ds_map_clear(tl_restock_noted);
            var tlPrimeStart = get_timer();
            scr_tl_restock_check(tl_restock_noted, true);
            scr_tl_debug_log("restock check", get_timer() - tlPrimeStart, "");
            tl_restock_primed = true;
            tl_restock_stamp = restockNow;
        }
        else if ((restockNow - tl_restock_stamp) >= 60)
        {
            var tlRestockStart = get_timer();
            scr_tl_restock_check(tl_restock_noted, false);
            scr_tl_debug_log("restock check", get_timer() - tlRestockStart, "");
            tl_restock_stamp = restockNow;
        }
    }
}

var tlSaveOk = variable_global_exists("timeDataMap") && variable_global_exists("playerGridX") && global.playerGridX != -4 && is_real(global.timeDataMap) && global.timeDataMap >= 0 && ds_exists(global.timeDataMap, ds_type_map);
var tlPlannerOn = !(variable_global_exists("tl_menu_sell_planner") && !global.tl_menu_sell_planner);

if (!tlSaveOk || !tlPlannerOn)
{
    if (tl_bld_active)
        scr_tl_rows_abort();
    
    if (tl_job_active || (is_array(tl_job_queue) && array_length(tl_job_queue) > 0))
    {
        tl_job_active = false;
        tl_job_rows = [];
        tl_job_tags = -1;
        tl_job_queue = [];
    }
    
    if (!tlSaveOk)
    {
        if (is_array(tl_hover_rows) && array_length(tl_hover_rows) > 0)
        {
            tl_hover_rows = [];
            tl_hover_stamp = -1;
            tl_rows_gen++;
            
            if (is_real(tl_buyer_cache) && tl_buyer_cache >= 0 && ds_exists(tl_buyer_cache, ds_type_map))
                ds_map_clear(tl_buyer_cache);
            
            if (is_real(tl_row_index) && tl_row_index >= 0 && ds_exists(tl_row_index, ds_type_map))
                ds_map_clear(tl_row_index);
        }
        
        if (!(is_real(tl_table) && tl_table >= 0 && ds_exists(tl_table, ds_type_map)))
        {
            var tlTableStart = get_timer();
            tl_table = scr_tl_table_load();
            scr_tl_debug_log("table load", get_timer() - tlTableStart, "");
        }
    }
}
else
{
    tl_rows_check_timer -= 1;
    
    if (tl_rows_check_timer <= 0)
    {
        tl_rows_check_timer = 60;
        scr_tl_rows_check();
    }
    
    scr_tl_job_step(tl_budget_job);
    scr_tl_rows_step(tl_budget_rows);
}

if (tl_open)
{
    global.consoleEnabled = true;
    
    if (keyboard_check_pressed(vk_escape))
    {
        if (tl_focus)
        {
            tl_focus = false;
        }
        else
        {
            tl_open = false;
            global.consoleEnabled = tl_prev_console;
        }
        
        keyboard_clear(vk_escape);
    }
    
    if (tl_focus)
    {
        tl_search = string_copy(keyboard_string, 1, 32);
        
        if (keyboard_check_pressed(vk_enter))
            tl_focus = false;
    }
    
    if (tl_refresh <= 0)
    {
        if (!(is_real(tl_table) && tl_table >= 0 && ds_exists(tl_table, ds_type_map)))
            tl_table = scr_tl_table_load();
        
        var traderTable = -1;
        
        if (is_real(tl_table) && tl_table >= 0 && ds_exists(tl_table, ds_type_map))
        {
            traderTable = ds_map_find_value(tl_table, "traders");
            
            if (is_undefined(traderTable))
                traderTable = -1;
        }
        
        var tlCollectStart = get_timer();
        tl_rows = scr_tl_collect(tl_comms, traderTable, tl_cats);
        scr_tl_debug_log("overlay rows", get_timer() - tlCollectStart, " (" + string(array_length(tl_rows)) + " traders)");
        tl_town_rows = scr_tl_collect_towns();
        tl_situation_rows = scr_tl_collect_situations();
        tl_refresh = 1;
        tl_rows_version++;
    }
}
