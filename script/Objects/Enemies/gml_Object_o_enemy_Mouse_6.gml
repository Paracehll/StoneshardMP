if (global.enemyinfo)
{
    if (!instance_exists(o_enemy_path_debug))
    {
        for (var i = 0; i < array_height_2d(tileArray); i++)
        {
            for (var j = 0; j < array_length_2d(tileArray, i); j++)
            {
                with (instance_create_depth(((xPreviousTurn - VSN) * 26) + (26 * i), ((yPreviousTurn - VSN) * 26) + (26 * j), 0, o_enemy_path_debug))
                    owner = other.id;
            }
        }
    }
    else
    {
        with (o_enemy_path_debug)
            instance_destroy();
    }
}
