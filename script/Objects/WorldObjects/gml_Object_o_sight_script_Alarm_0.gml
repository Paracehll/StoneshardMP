with (o_verren_brynn)
{
    scr_voice_text(other.text2, -4, 9220290);
    scr_actionsLog("speech", [scr_actionsLogGetName(id), scr_actionsLogSpeechFormat(other.text2)]);
}

instance_destroy();
