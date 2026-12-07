open_script = function()
{
    if (scr_quest_get_started("mannshireHerbalist"))
    {
        scr_quest_set_progress("mannshireHerbalist", "mannshireHerbalist_find", 1);
        scr_quest_set_progress("mannshireHerbalist", "mannshireHerbalist_reward", 0);
    }
};
