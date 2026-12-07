if (scr_quest_get_progress("BanditFarm", "BanditFarmFind") == 0)
{
    with (o_bandit_spawner_BanditFarm)
    {
        event_user(0);
        instance_destroy();
    }
    
    instance_destroy();
}
else
{
    instance_destroy(o_bandit_spawner_BanditFarm);
}
