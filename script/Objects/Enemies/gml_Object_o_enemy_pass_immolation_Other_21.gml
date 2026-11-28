event_inherited();

if (instance_exists(owner))
{
    with (owner)
    {
        scr_audio_play_at(1797);
        scr_guiAnimation_ext(x, y, 1760, 1, 1, 0, 16777215, 0);
    }
    
    with (o_vamp)
    {
        if (id != other.owner)
        {
            if (scr_tile_distance(id, other.owner) < other.owner.VSN)
                scr_effect_create(6123, 8, id, id);
        }
    }
}
