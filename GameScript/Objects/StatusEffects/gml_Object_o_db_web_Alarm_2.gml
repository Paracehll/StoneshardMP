event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "FMB", 30);
    ds_map_add(other.data, "Miscast_Chance", 30);
    ds_map_add(other.data, "EVS", -100);
    ds_map_add(other.data, "PRR", -50);
    ds_map_add(other.data, "Block_Recovery", -0.5 * Block_Recovery);
    ds_map_add(other.data, "CTA", -50);
    scr_enemy_toggle_flight(false);
    
    if (is_player())
        scr_random_speech("debuffNet");
    
    scr_skill_call_buff(1502);
}

net = scr_onUnitEffectCreate(target, 1441, -55);
duration = min(duration, 8);
