function scr_interact_with_player_simple()
{
    var interact = false;
    
    with (o_player)
        interact = scr_can_interract(other.id, range, 0);
    
    return interact;
}
