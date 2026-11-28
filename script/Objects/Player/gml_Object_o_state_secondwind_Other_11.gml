with (o_player)
{
    if (other.save_counter <= 0 && HP == 0 && scr_chance_value(50))
    {
        HP = 1;
        
        if (!scr_playerPerkExists(6730))
            other.save_counter = 30;
    }
}
