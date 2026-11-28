if (is_open && instance_exists(owner))
{
    var _loss_mp = (owner.max_mp - owner.MP) / (owner.max_mp * 0.01);
    var _current_mp = 100 - _loss_mp;
    ds_map_replace(data, "Magic_Power", 0.1 * _current_mp);
    ds_map_replace(data, "MP_Restoration", 0.1 * _loss_mp);
}

event_inherited();
