event_inherited();

if (scr_globaltile_get("Breakfast_Available") && room == r_tavern_GoldenSpikeInn2floor)
    scr_npc_golden_spike_breakfast_start();
