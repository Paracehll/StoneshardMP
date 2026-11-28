event_inherited();

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MeetVerren") >= 0)
    instance_destroy(id, 0);

if (scr_globaltile_get("VerrenCart"))
{
    if (!scr_dialogue_complete("brynnArrival01") && room == r_BrynnStables)
    {
        dialog_id = "gwynell_answers_brynn_arrival";
        scr_dialogue_start();
        
        with (o_cutscene_controller)
        {
            event_user(0);
            alarm[0] = 15;
        }
        
        with (o_player)
            scr_setside(other.id);
    }
    
    if (!scr_dialogue_complete("mannshiretalk_pc01") && room == r_Mannshire)
        scr_dialogue_start("mannshire_verren_cart_arrival");
}
