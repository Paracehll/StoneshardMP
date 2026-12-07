event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_attack, 0);
    spr = default_sprite;
    sprite_index = spr;
    is_life = true;
}
