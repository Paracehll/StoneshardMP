var damage = 0;

if (instance_exists(owner))
    Unholy_Damage = 9;

damage = scr_skill_damage();

with (owner)
{
    with (target)
        scr_guiAnimation_ext(x, y, 1746, 1, 1, 0, 16777215, 0);
    
    diss = -200 - random(50);
}

steal = damage;
alarm[1] = 2;
