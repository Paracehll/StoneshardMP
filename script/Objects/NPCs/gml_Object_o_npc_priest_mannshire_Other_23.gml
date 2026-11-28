topic = "topicHub";

if (room == r_tavernmannshireinside1floor)
{
    if (!scr_dialogue_complete("josh_drunk01"))
        topic = "topicEvening1";
    else
        topic = "topicEvening2";
}

event_inherited();
