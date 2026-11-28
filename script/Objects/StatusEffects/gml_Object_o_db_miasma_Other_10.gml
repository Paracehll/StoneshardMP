event_inherited();
event_user(5);

if (scr_chance_value(3))
    scr_effect_create(5951, 1);

if (stage < 4)
    stage++;

if (stage == 4 && scr_atr("Intoxication") >= 50)
{
    scr_damage_with_calc(target, true, 100, id, true);
    stage = 0;
}
