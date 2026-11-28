function scr_hint_ranged()
{
    if (!scr_dialogue_complete("ranged"))
    {
        scr_dialogue_complete("ranged", true);
        scr_hintCreate(50, global.cameraHeight / 2, "ranged", 1, scr_hint_ranged2, 1);
    }
}

function scr_hint_ranged2()
{
    scr_hintCreate(50, global.cameraHeight / 2, "ranged", 2, scr_hint_ranged3, 1);
}

function scr_hint_ranged3()
{
    scr_hintCreate(50, global.cameraHeight / 2, "ranged", 3, -4, 1);
}
