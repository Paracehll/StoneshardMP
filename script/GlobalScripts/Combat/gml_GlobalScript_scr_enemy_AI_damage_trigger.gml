function scr_enemy_AI_damage_trigger()
{
    if (instance_exists(last_attacker))
    {
        if (scr_is_animal() && !scr_is_prey_animal())
        {
            if (!is_player(last_attacker) && instance_is(last_attacker, 3804))
            {
                var _priority_current = scr_enemy_target_damage_priority_get(target, 0);
                target = last_attacker;
                scr_enemy_target_priority_add(target, _priority_current, false);
                scr_enemy_target_priority_add(target, 30, true);
                scr_stateNPCCombat();
            }
        }
    }
}
