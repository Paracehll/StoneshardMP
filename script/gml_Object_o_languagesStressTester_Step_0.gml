if (global.consoleEnabled)
    exit;

if (langIndex == -2 && alarm[0] == -1 && keyboard_check_pressed(ord("L")))
{
    visible = true;
    alarm[0] = alarmDelay;
    text = "[LANGUAGES STRESS-TESTER]";
}
