function scr_hint_cooking1()
{
    if (!scr_dialogue_complete("cooking"))
    {
        scr_dialogue_complete("cooking", true);
        scr_hintCreate(50, global.cameraHeight / 2, "cooking", 1, scr_hint_cooking2, 1);
    }
}

function scr_hint_cooking2()
{
    scr_hintCreate(50, global.cameraHeight / 2, "cooking", 2, -4, 1);
}
