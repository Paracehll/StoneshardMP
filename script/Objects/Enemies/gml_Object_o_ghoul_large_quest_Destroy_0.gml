event_inherited();

if (is_full_destroy)
{
    if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul") == 0)
    {
        scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul", 1);
        scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_Reward", 0);
    }
}
