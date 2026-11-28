function scr_unitTurnCheckPlayerTurn()
{
    with (o_player)
    {
        if (enemy_iteration == 0)
            return true;
    }
    
    return false;
}
