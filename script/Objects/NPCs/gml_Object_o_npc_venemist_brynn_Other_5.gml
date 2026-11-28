event_inherited();
instance_destroy_enemy_not_execute();

if (object_index == o_npc_venemist_brynn && (global.locationX != global.playerGridX || global.locationY != global.playerGridY))
{
    if (scr_dialogue_complete("rewardVenemist01") || scr_dialogue_complete("rewardVenemist02"))
        scr_npc_set_global_info("is_removed_from_tavern", true);
}
