if (variable_global_exists("bs_menu_hotkey") && is_string(global.bs_menu_hotkey) && global.bs_menu_hotkey != bs_hotkey_name)
{
    bs_hotkey_name = global.bs_menu_hotkey;
    var keyDigits = string_digits(bs_hotkey_name);
    var keyNum = (keyDigits == "") ? 0 : real(keyDigits);
    
    if (string_char_at(bs_hotkey_name, 1) == "F" && keyNum >= 1 && keyNum <= 12)
        bs_hotkey = (112 + keyNum) - 1;
}

if (!scr_bs_can_use())
{
    if (bs_seed != -1)
        scr_bs_unload();
    
    if (bs_open)
    {
        bs_open = false;
        bs_focus = false;
        
        if (variable_global_exists("consoleEnabled"))
            global.consoleEnabled = bs_prev_console;
    }
    
    exit;
}

if (bs_seed == -1 || bs_seed != global.seed)
    scr_bs_sync();

if (bs_seed != -1 && bs_import_seed != bs_seed && scr_bs_import())
    bs_import_seed = bs_seed;

if (room != bs_last_room)
{
    bs_last_room = room;
    bs_scan_timer = min(bs_scan_timer, 20);
}

bs_scan_timer -= 1;

if (bs_scan_timer <= 0)
{
    bs_scan_timer = 60;
    scr_bs_scan();
}

if (bs_dirty)
{
    bs_save_timer -= 1;
    
    if (bs_save_timer <= 0)
        scr_bs_write();
}

if (keyboard_check_pressed(bs_hotkey))
{
    if (bs_open)
    {
        bs_open = false;
        bs_focus = false;
        global.consoleEnabled = bs_prev_console;
    }
    else if (!global.consoleEnabled)
    {
        if (bs_built && bs_lang != scr_bs_lang())
            bs_built = false;
        
        if (!bs_built)
            scr_bs_build();
        
        if (bs_built)
        {
            bs_open = true;
            bs_prev_console = global.consoleEnabled;
            bs_focus = false;
            bs_list_sig = "";
            bs_detail_sig = "";
        }
    }
}

if (bs_open)
{
    global.consoleEnabled = true;
    
    if (keyboard_check_pressed(vk_escape))
    {
        if (bs_focus)
        {
            bs_focus = false;
        }
        else
        {
            bs_open = false;
            global.consoleEnabled = bs_prev_console;
        }
        
        keyboard_clear(vk_escape);
    }
    
    if (bs_focus)
    {
        bs_search = string_copy(keyboard_string, 1, 32);
        
        if (keyboard_check_pressed(vk_enter))
            bs_focus = false;
    }
    else if (bs_open)
    {
        var stepDir = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
        var listCount = is_array(bs_list) ? array_length(bs_list) : 0;
        
        if (stepDir != 0 && listCount > 0)
        {
            var pos = -1;
            
            for (var i = 0; i < listCount; i++)
            {
                if (bs_list[i] == bs_sel)
                {
                    pos = i;
                    break;
                }
            }
            
            var nextPos = pos + stepDir;
            
            while (nextPos >= 0 && nextPos < listCount && bs_list[nextPos] < 0)
                nextPos += stepDir;
            
            if (nextPos >= 0 && nextPos < listCount && bs_list[nextPos] >= 0)
            {
                bs_sel = bs_list[nextPos];
                bs_variant = 0;
                bs_detail_scroll = 0;
                bs_detail_sig = "";
                
                if (nextPos < bs_list_scroll)
                    bs_list_scroll = nextPos;
                else if (nextPos >= (bs_list_scroll + bs_list_rows))
                    bs_list_scroll = (nextPos - bs_list_rows) + 1;
            }
        }
        
        var formDir = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
        
        if (formDir != 0 && bs_sel >= 0)
        {
            var formCount = array_length(scr_bs_at(scr_bs_at(bs_entries, bs_sel, []), 4, []));
            var nextForm = clamp(bs_variant + formDir, 0, max(0, formCount - 1));
            
            if (nextForm != bs_variant)
            {
                bs_variant = nextForm;
                bs_detail_scroll = 0;
                bs_detail_sig = "";
            }
        }
    }
}
