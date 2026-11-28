position_tag = "AldaCabin_Inside";
target = 667;

transition_script = function()
{
    with (o_net_trap)
        instance_destroy(id, false);
};

if (scr_quest_get_complete("GatheringFollowersHuntress"))
    transition_script();
