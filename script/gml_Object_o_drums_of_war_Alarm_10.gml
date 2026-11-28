with (owner)
{
    spr = 13440;
    sprite_index = spr;
    image_index = 0;
    image_speed = 1;
    is_life = false;
    scr_audio_play_at(610);
}

with (o_enemy)
{
    if (scr_enemy_vision_check(id, other.owner))
        array_push(other.target_array, id);
}

event_inherited();
