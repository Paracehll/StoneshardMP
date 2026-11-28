function scr_npc_choose_voice_tag_neutral(arg0)
{
    if (voice_tag_neutral != "")
    {
        var _timestamp = scr_globaltile_get("VisitTime", village_xy[0], village_xy[1], -4);
        
        if (_timestamp != -4)
        {
            var _daysPassed = scr_timeGetPassed(_timestamp, 3);
            
            if (_daysPassed >= 3)
                voice_tag_neutral = arg0;
        }
    }
}
