if (is_activate && duration)
{
    with (target)
        scr_effect_create(5950, 1, id, id);
    
    Bodypart_Target = choose("head", "tors");
    event_inherited();
}
