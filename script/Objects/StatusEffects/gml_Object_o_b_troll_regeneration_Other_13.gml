event_inherited();

if (scr_attack_result_is_melee())
{
    scr_temp_incr_atr("Damage_Received", 200, 3, target, target);
    scr_atr_calc(target);
    instance_destroy();
}
