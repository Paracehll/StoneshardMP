function scr_hint_darkness()
{
    if (!scr_dialogue_complete("dark"))
    {
        scr_dialogue_complete("dark", true);
        scr_hintCreate(50, global.cameraHeight / 2, "dark", 1, scr_hint_darkness2);
    }
}

function scr_hint_darkness2()
{
    scr_hintCreate(50, global.cameraHeight / 2, "dark", 2, scr_hint_darkness3, 1);
}

function scr_hint_darkness3()
{
    scr_hintCreate(50, global.cameraHeight / 2, "dark", 3, -4, 1);
}
