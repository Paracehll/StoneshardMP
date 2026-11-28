function scr_mod_init_elm_quest()
{
    if (!scr_quest_get("mod_re_cure_elm"))
        new QuestDefinition("mod_re_cure_elm").Task("mod_re_find_artifacts").SetDescription("mod_re_find_artifacts_desc").Register();
}
