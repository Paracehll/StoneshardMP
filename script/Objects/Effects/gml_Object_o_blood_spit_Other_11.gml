with (scr_guiAnimation(4322))
{
    scr_audio_play_at(1957);
    depth_offset = -5;
    scr_set_lt();
}

if (!is_shield_block)
{
    if (instance_exists(target))
    {
        with (instance_create_depth(target.x - 13, target.y - 13, 0, o_blood_puddle))
        {
            owner = other.owner;
            duration = 4;
        }
    }
}
