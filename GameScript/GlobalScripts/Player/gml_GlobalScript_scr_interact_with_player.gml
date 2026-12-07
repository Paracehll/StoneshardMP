function scr_interact_with_player(arg0)
{
    var interact;
    
    with (o_player)
        interact = scr_can_interract(other.id, arg0, 0);
    
    return interact;
}
