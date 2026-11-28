image_speed = 0;
count = 0;
MaxCount = 0;
depth = -y - 450;

start = function(arg0)
{
    image_speed = 1;
    sprite_index = s_bell_start;
    MaxCount = arg0;
};

timeCheck = function()
{
    var _hours = ds_map_find_value(global.timeDataMap, "hours");
    
    switch (_hours)
    {
        case 6:
            start(6);
            break;
        
        case 16:
            start(4);
            break;
        
        case 20:
            start(8);
            break;
    }
};
