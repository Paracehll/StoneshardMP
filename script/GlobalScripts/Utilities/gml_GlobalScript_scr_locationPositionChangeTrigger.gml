function scr_locationPositionChangeTrigger(arg0, arg1, arg2, arg3)
{
    if (arg2 != -1 && arg3 != -1)
    {
        scr_globaltile_situations_validate(arg0, arg1);
        scr_globaltile_situations_discover(arg0, arg1);
        scr_locationTriggerLeave(arg2, arg3);
        scr_locationTriggerEnter(arg0, arg1);
    }
    
    scr_globaltile_seed_validate("seed", arg0, arg1);
    scr_globaltile_seed_validate("growSeed", arg0, arg1);
    scr_globaltile_seed_validate("mobsSeed", arg0, arg1);
    scr_globaltile_seed_validate("presetSeed", arg0, arg1);
    scr_globaltile_seed_validate("containersSeed", arg0, arg1);
    scr_globaltile_seed_validate("Trade_Seed", arg0, arg1);
    scr_enterMarkersClear(arg0, arg1);
}
