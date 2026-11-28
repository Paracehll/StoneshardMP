cd_delay = save_counter > 0;

if (!cd_delay)
{
    event_inherited();
}
else
{
    save_counter = 0;
    cd_delay = false;
    
    with (o_player)
        lock_movement = false;
    
    with (o_wormhole_mark)
    {
        other.target = target;
        force = true;
        event_user(3);
    }
    
    event_user(5);
}
