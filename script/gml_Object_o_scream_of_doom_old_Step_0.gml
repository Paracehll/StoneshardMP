event_inherited();
var _trg_speed = 5;
speed = 6;
image_speed = speed / _trg_speed;
image_alpha = lerp(image_alpha, 1, 0.3);
image_yscale = image_alpha;
depth = -y - 26;
image_angle = direction;
