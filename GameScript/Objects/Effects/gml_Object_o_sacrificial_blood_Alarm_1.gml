target = scr_skill_reflection(target);
scr_effect_create(5942, 0, target, owner);

with (target)
{
    with (scr_guiAnimation_ext(x, y, 159, 1, 1, 0, 16777215))
        block_disable_frame -= 4;
}

instance_destroy();
