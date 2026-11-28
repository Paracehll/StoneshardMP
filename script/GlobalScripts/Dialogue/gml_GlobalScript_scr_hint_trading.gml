function scr_hint_trading()
{
    if (!scr_dialogue_complete("hint_trading"))
    {
        scr_dialogue_complete("hint_trading", true);
        scr_hintCreate(global.cameraWidth - 50, global.cameraHeight / 2, "trading", 1, scr_hint_trading2, false, 2, 1);
    }
}

function scr_hint_trading2()
{
    var _hint = scr_hintCreate(global.cameraWidth - 50, global.cameraHeight / 2, "trading", 2, -4, true, 2, 1);
    
    if (_hint != -4)
    {
        scr_hintArrowCreate(_hint, 3762, 15, 25, function()
        {
            with (instance_find(o_inventory_category, 1))
                return !is_activate;
            
            return false;
        });
    }
}
