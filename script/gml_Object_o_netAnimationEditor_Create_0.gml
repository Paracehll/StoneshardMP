depth = -12500;
blockGUI = -4;
logText = "N/A";
logTextColor = 16777215;

logTextUpdate = function(arg0, arg1 = 16777215)
{
    logText = arg0;
    logTextColor = arg1;
    alarm[0] = room_speed * 5;
};
