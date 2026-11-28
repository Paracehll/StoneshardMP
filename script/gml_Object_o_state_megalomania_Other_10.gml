event_inherited();

with (o_player)
{
    if (in_battle)
    {
        var _chance = (scr_atr("Morale") / 20) + (5 - (scr_atr("Sanity") / 10));
        
        if (scr_chance_value(_chance))
        {
            scr_random_speech("megalomania_bark", 100);
            
            with (o_enemy)
            {
                if (visible)
                    scr_morale_megalomania_bark(id);
            }
            
            scr_noise_produce(16, grid_x, grid_y);
        }
    }
}

event_user(5);
