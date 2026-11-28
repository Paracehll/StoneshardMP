function scr_caravanEventDisableDialogue()
{
    if (!scr_caravanEventExists())
        exit;
    
    ds_map_set(global.caravan_event_active, "dialogue_disabled", true);
    
    with (o_NPC)
    {
        animation_speech_key = "";
        
        with (target)
        {
            if (object_is_ancestor(object_index, o_NPC_target))
            {
                if (animation_speech_key != "")
                    animation_speech_key = "";
            }
        }
    }
    
    with (o_NPC_target)
    {
        if (animation_speech_key != "")
            animation_speech_key = "";
    }
}
