image_speed = 1;
depth = -y - 50;
scr_set_lt();
scr_audio_play_at(choose(734, 735), 624);
grid_x = x / 26;
grid_y = y / 26;

with (o_pass_skill_residual_charge)
{
    if (is_open && instance_exists(owner))
    {
        if (scr_tile_distance(other.id, owner) <= owner.VSN)
            scr_temp_effect_update(object_index, owner, "Electromantic_Power", 10, 1200, 1);
    }
}
