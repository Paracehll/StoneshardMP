event_inherited();

condition_function = function()
{
    var _reputation = scr_globaltile_get("reputation");
    
    if (_reputation >= 4000 && !scr_dialogue_complete("admirationVigmar00"))
        return true;
    
    return false;
};

dialog_id = "willow_vigmar_admiration";
owner = 1527;
