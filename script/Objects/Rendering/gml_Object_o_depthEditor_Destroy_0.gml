instance_destroy(blockGUI);

with (oCamera)
{
    ignoreMenusBackground = false;
    ignoreInvisibleSkills = false;
    ignoreCutscene = false;
    ignoreGUI = false;
}

if (!global.fog)
    scr_console_command("fog");

if (!global.UI_is_on)
    scr_console_command("gui");
