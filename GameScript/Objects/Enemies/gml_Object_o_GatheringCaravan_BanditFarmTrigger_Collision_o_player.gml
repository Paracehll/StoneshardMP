if (scr_quest_get_progress("BanditFarm", "BanditFarmFind") == 0)
{
    scr_quest_set_progress("BanditFarm", "BanditFarmFind", 1);
    scr_quest_set_progress("BanditFarm", "BanditFarmClear", 0);
    instance_destroy();
}
