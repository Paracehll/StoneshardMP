function scr_percent_hp(arg0, arg1 = id)
{
    with (arg1)
        return (max_hp - HP) / (max_hp * arg0);
}

function scr_percent_mp(arg0, arg1 = id)
{
    with (arg1)
        return (max_mp - MP) / (max_mp * arg0);
}
