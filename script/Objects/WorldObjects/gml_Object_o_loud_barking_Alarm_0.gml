scr_noise_source_produce(18, owner);

with (o_Bandit)
{
    if (scr_tile_distance(id, other.owner) < 20)
    {
        if (state == "idle")
            scr_stateSearch();
    }
}

instance_destroy();
