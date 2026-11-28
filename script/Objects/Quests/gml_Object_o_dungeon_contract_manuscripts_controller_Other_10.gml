event_inherited();
stage = stageGet();

if (stage > 0)
{
    var _stage = stage;
    
    if (_stage != stagePrevious)
    {
        with (o_b_dark_blessing)
        {
            if (!have_duration)
            {
                stage = _stage;
                event_user(5);
            }
        }
    }
    
    with (o_enemy)
    {
        if (object_is(object_index, 3806) && !scr_instance_exists_in_list(6120))
            scr_effect_create(6120, -1, id, id, _stage);
    }
}
else if (stage != stagePrevious)
{
    with (o_b_dark_blessing)
    {
        if (!have_duration)
            instance_destroy();
    }
}

stagePrevious = stage;
