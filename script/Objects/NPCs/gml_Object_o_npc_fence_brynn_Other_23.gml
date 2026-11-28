topic = "topicHub";

if (!scr_dialogue_complete("introFenceBrynn00"))
{
    topic = "topic0";
}
else
{
    with (o_inv_slot)
    {
        if (equipped)
        {
            if (ds_map_find_value(data, "idName") == "Verren Ring" && !scr_dialogue_complete("ringVerrenFence02"))
                other.topic = "topic5";
        }
    }
}

event_inherited();
