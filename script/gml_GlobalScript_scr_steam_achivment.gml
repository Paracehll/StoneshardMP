function scr_steam_achivment(arg0)
{
    if (!steam_get_achievement(arg0))
        steam_set_achievement(arg0);
}

function scr_steam_achivment_teory_and_praxis_check(arg0 = "N/A")
{
    if (arg0 != "N/A")
        scr_atr_incr(arg0, 1);
    
    if (scr_atr("Theory_&_Praxis_Treatise") >= 30 && scr_atr("Theory_&_Praxis_Skills") >= 30)
        scr_steam_achivment("Theory_&_Praxis");
}

function scr_steam_achivment_whattimetobealive()
{
    with (o_player)
    {
        var _effectCount = 0;
        var _effectArray = [6032, 6038, 6026, 6042, 5993, 5985, 5972, 5978, 5981, 5989];
        
        for (var i = 0; i < array_length(_effectArray); i++)
        {
            if (scr_instance_exists_in_list(_effectArray[i]))
                _effectCount++;
        }
        
        if (_effectCount >= 3)
            scr_steam_achivment("What_a_Time_to_be_Alive");
    }
}
