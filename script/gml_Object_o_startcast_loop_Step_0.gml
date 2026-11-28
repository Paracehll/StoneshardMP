if (state != state_previous)
{
    event_user(0);
    image_index = 0;
    state_previous = state;
}

if (instance_exists(o_player))
    image_xscale = o_player.image_xscale;
