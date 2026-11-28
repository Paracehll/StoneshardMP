function scr_stateIndicatorDestroy(arg0)
{
    with (o_unit_state_indicator)
    {
        if (owner == arg0)
            instance_destroy();
    }
}
