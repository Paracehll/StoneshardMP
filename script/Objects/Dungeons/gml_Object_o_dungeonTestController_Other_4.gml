var deltaSize = 1000;
instance_create_depth(0, 0, 0, o_controller);
instance_create_depth(0, 0, 0, o_fogrender);

with (instance_create_depth(0, 0, 0, o_shader_start))
{
    var_color = [0.2823529411764706, 0.5019607843137255, 0.4392156862745098];
    
    for (var i = 3; i < 24; i += 3)
    {
        var_color[i] = var_color[0];
        var_color[i + 1] = var_color[1];
        var_color[i + 2] = var_color[2];
    }
}

instance_create_depth(room_width / 2, room_height / 2, 0, o_abstract_player);

with (o_free_place)
    event_user(0);

with (o_abstract_stuff)
    event_user(10);

instance_destroy();
