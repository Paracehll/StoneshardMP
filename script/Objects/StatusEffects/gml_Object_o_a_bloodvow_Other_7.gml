if (sprite_index == s_bvowaura_start)
    sprite_index = s_bvowaura_loop;

if (!instance_exists(target) || !instance_exists(owner))
{
    if (sprite_index == s_bvowaura_loop)
        sprite_index = s_bvowaura_end;
    else
        instance_destroy();
}
