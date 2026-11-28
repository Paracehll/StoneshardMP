event_inherited();

if (!is_load)
{
    if (is_player(target))
    {
        var _player_class = scr_atr("classKey");
        
        if (object_index != o_db_pain3)
        {
            if (_player_class == "Dervish")
                scr_random_speech("painInjuryMahir");
            else if (_player_class == "Beastslayer")
                scr_random_speech("painInjuryHilda");
        }
        
        if (scr_atr("Pain") >= 50)
            scr_random_speech("pain");
    }
    else
    {
        with (target)
        {
            if (faction_key == "Vampire")
            {
                if (Tier > 2)
                    scr_random_speech("painProselyteMonster", -4, id);
                else
                    scr_random_speech("painProselyteHuman", -4, id);
            }
        }
    }
}
