if (alarm[0] != -1 && keyboard_check_pressed(vk_space))
{
    __show_debug_message("[ROOM STRESS-TESTER] TEST STOPPED!");
    global.playerGodMode = false;
    global.playerNoPain = false;
    global.is_nocd = false;
    global.isStressTest = false;
    alarm[0] = -1;
    instance_destroy();
}
