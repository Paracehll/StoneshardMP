scr_noise_source_produce(26, owner);

with (o_proselyte)
{
    if (scr_tile_distance(id, other.owner) <= 9)
    {
        var _effect = choose(6118, 6108, 6107);
        scr_effect_create(_effect, 6, id, id, 1, false);
        
        with (scr_guiAnimation(1748, 1, 1, 0))
            scr_set_lt();
    }
}

instance_destroy();
