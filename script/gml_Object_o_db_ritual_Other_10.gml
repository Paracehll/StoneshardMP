event_inherited();

if (stage)
    stage--;

if (stage == 0)
{
    if (stageBase > 80)
        stageBase -= scr_globaldungeonTierGet();
    else
        stageBase = 80;
    
    stage = stageBase;
    scr_ressurection(100, 0.33, 1, false, false, 1, 0.1);
}
