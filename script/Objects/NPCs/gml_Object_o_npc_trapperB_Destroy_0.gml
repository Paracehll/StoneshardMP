event_inherited();

if (is_full_destroy)
{
    if (room != r_Osbrook && room != r_Mannshire)
    {
        scr_delete_npc("any");
        scr_dialogue_complete("bran_is_dead", 1);
    }
}
