depth = 55;
image_index = random(image_number);
var _borderShift = 390;

if (x > _borderShift && y > _borderShift && x < (room_width - _borderShift) && y < (room_height - _borderShift))
    instance_create_depth(x + 78, y + 78, 0, o_roadBanditSpawner);

alarm[0] = 10;
