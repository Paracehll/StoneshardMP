with (owner)
{
    if (HP >= (max_hp * 0.5))
        scr_effect_create(1502, 3, id, id);
}

Unholy_Damage = 13;
scr_skill_damage();

with (target)
    scr_effect_create(9439, 3, id, id);

instance_destroy();
