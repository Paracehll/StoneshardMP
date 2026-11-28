function scr_stateSearch()
{
    scr_suspicious();
    state = "search";
    
    if (suspicious_voice_tag != "")
        scr_random_speech(suspicious_voice_tag, -4, id);
}
