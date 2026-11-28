function scr_enemy_suspicious_text_get()
{
    var _index = 35;
    
    switch (state)
    {
        case "idle":
            _index = 35;
            break;
        
        case "attack":
        case "npc combat":
            _index = 37;
            break;
        
        case "search":
        case "alarm":
            _index = 36;
            break;
        
        case "flee":
            _index = 59;
            break;
    }
    
    return ds_list_find_value(global.other_hover, _index);
}
