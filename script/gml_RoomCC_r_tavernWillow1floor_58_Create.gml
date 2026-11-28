sprite_index = s_ivy_dice;
target_1 = 7790;
target_2 = 1529;
target_1_snd = 695;
target_2_snd = 2419;
var _is_work = false;

with (140229)
{
    if (npc_sprite == 12344)
        _is_work = true;
}

is_work = _is_work;
visible = _is_work;
depth = -y + 10;
var _sprite = 13085;

if (_is_work)
    _sprite = 16112;

with (140231)
{
    npc_sprite = _sprite;
    
    if (npc_sprite == 13085)
        ds_list_add(work_sound_list, 2343);
}
