if (scr_quest_get_progress("MillersLostKey", "MillersLostKey_OpenWarehouse") == 0)
{
    scr_quest_set_progress("MillersLostKey", "MillersLostKey_OpenWarehouse", 1);
    scr_quest_set_complete("MillersLostKey");
}

scr_dialogue_complete("__millers_lost_key_barn_visited", true);
