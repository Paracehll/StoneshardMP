var _markID = markID;

with (guiParent)
{
    mapTargetX = _markID.guiLayoutOffsetLeft / mapScale;
    mapTargetY = _markID.guiLayoutOffsetTop / mapScale;
    seaCloudsSpeedMultiplierNext = 5;
    
    if (other.timeSecondsPassed > 0)
    {
        scr_timeUpdate(other.timeSecondsPassed);
        other.timeSecondsPassed = 0;
        scr_globalmapDayNightColorUpdate();
        scr_globalmapRedraw(5272);
    }
}

if (alarm[0] == -1 && state != -1)
    event_user(state);
