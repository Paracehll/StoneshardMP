timer = get_timer();
timerPart = -1;
randomize();
surface_depth_disable(true);
gpu_set_zwriteenable(false);
scr_slotsInit();
scr_settingsInit();
scr_guiControllerCreate();
scr_guiBaseContainersCreate();
scr_fontsUpdate();
instance_create_depth(-50, -50, 0, o_cameraController);
instance_create_depth(-50, -50, 0, o_cursorController);
instance_create_depth(-50, -50, 0, o_escapeButtonController);
instance_create_depth(-50, -50, 0, o_gain_mute_controller);
instance_create_depth(-50, -50, 0, o_brightness_effect);
loading = scr_loadingCreate();
isDataReady = false;
isSoundReady = false;
isTextReady = false;
dataLoader = -4;
soundLoader = -4;
textLoader = -4;
alarmDelayLoaderStart = 5;
alarmDelayLoaderFinish = 5;
alarm[0] = room_speed;

if (global.is_running_modded == -1)
    scr_debug_perform_running_modded_check();

global._msl_log = instance_create_depth(0, 0, -100, o_msl_log);

if (!instance_exists(o_bestiary))
    instance_create_depth(0, 0, 10000, o_bestiary);

if (!instance_exists(o_trader_lookup))
    instance_create_depth(0, 0, 10000, o_trader_lookup);
