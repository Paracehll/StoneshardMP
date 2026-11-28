function scr_noise_receiver_make(arg0)
{
    var _receiver = instance_create_depth(x, y, depth, o_noise_receiver);
    _receiver.owner = arg0;
    return _receiver;
}
