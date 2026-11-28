event_inherited();

if (!playerMet && place_meeting(x, y, o_player))
    playerMet = true;

if ((0 || global.playerGridX == -4) || !instance_exists(o_reward_container))
{
    if (alarm[0] == -1 && playerMet)
    {
        scr_smoothSaveAuto();
        instance_destroy();
    }
}
else
{
    alarm[0] = alarmDelay;
}
