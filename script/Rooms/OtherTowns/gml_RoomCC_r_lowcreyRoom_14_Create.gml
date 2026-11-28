on_tavern = false;

if (scr_quest_get_progress("questManticore", "questManticore_ElixirWait") == 0)
    target_array = [211503, 211503, 211503, 211503];
else if (scr_quest_get_progress("questManticore", "questManticore_TakeElixir") == 0)
    target_array = [211503, 211503, 211503, 211503];
else if (scr_quest_get_progress("questManticore", "questManticore_TakeElixir") == 1)
    target_array = [211506, 211506, 211506, 211506];
else
    target_array = [211505, 211505, 211505, 211505];

place = "lab";
