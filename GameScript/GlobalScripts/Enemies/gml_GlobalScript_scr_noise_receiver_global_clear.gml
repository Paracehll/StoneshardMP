function scr_noise_receiver_global_clear()
{
    with (o_noise_receiver)
    {
        if (!instance_exists(owner) && !scr_instanceExistsCulled(owner))
            instance_destroy();
    }
}
