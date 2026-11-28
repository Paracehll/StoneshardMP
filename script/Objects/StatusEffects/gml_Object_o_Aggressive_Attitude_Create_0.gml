event_inherited();
alarmDelay = 4;

if (!instance_exists(o_skill_attack_mode_shot))
    scr_guiCreateInteractive(global.guiBaseContainerVisible, 6382, depth, -100, -100);

scr_attitude_atr(3);
escape_button_control = true;
isShootingMode = false;
control_button = 12;
conditions = false;
info = false;
scr_guiInteractiveStateUpdate(id, 23);
