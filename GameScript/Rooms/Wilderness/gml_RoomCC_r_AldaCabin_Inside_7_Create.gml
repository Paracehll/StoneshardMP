target_tag = "H2";
npc_sprite = 12603;

if (scr_dialogue_complete("hutAlda05A") || scr_dialogue_complete("hutAlda06") || scr_quest_get_progress("GatheringFollowersHuntress", "GatheringFollowersHuntress_MeetAldaAtCamp") > -1)
{
    npc_sprite = 918;
}
else
{
    idle_state = false;
    scr_audio_play_at(27);
}
