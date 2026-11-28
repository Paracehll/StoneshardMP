function cutscenre_player_pathstart(arg0)
{
    with (o_player)
    {
        step = 0;
        scr_turn(other.cutscene_player_position[arg0][0], other.cutscene_player_position[arg0][1]);
    }
}
