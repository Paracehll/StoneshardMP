if (alarm[0] != -1)
    exit;

var _shake = shake;

with (oCamera)
{
    x += random_range(-_shake, _shake);
    y += random_range(-_shake, _shake);
}

if (scr_chance_value(particle_fall_chance))
{
    var _object = particle_fall_object;
    
    with (instance_create_depth(global.cameraX + irandom(global.cameraWidth), global.cameraY - 50, 0, o_plank))
        sprite_index = _object;
}
