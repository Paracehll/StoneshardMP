function scr_interact_with_player_ext(arg0, arg1)
{
    var interact;
    
    with (o_player)
        interact = scr_can_interract(other.id, arg0, arg1);
    
    return interact;
}
