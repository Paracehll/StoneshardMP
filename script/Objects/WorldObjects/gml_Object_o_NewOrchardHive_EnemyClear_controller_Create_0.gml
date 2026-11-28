if (scr_quest_get_progress("NewOrchardHive", "NewOrchardHive_DestroyHive") == 1 && scr_quest_get_progress("NewOrchardHive", "NewOrchardHive_KillHornets") == 1)
    instance_destroy();

alarm[0] = 50;
