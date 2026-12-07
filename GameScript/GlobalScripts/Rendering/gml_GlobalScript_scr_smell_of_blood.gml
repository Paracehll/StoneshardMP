function scr_smell_of_blood()
{
    if (argument_count > 0)
    {
        bHit_Chance += 15;
        bCRT += 3;
        bFMB -= 5;
        var a = argument[0];
    }
    else if (instance_exists(o_player))
    {
        if (scr_tile_distance(id, 5376) < 45)
        {
            if (o_player.HP < (o_player.max_hp * 0.5) || scr_instance_exists_in_list(6043, o_player.buffs))
            {
                if (state != "attack")
                    scr_agred(100);
            }
        }
    }
}
