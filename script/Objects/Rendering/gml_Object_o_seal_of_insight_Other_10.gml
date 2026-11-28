event_inherited();

if (!instance_exists(owner))
{
    if (instance_exists(o_player))
        owner = o_player.id;
}
