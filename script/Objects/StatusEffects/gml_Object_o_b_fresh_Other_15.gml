event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    var _mp = 0.05 * max_mp;
    var _fatigue_gain = 10;
    
    if (instance_exists(o_pass_skill_halt) && o_pass_skill_halt.is_open)
    {
        _mp = 0.1 * max_mp;
        _fatigue_gain = 20;
        ds_map_add(other.data, "Fatigue_Change", -0.01);
    }
    
    ds_map_add(other.data, "MP", _mp);
    ds_map_add(other.data, "MP_Restoration", 5);
    ds_map_add(other.data, "Fatigue_Gain", _fatigue_gain);
    
    if (instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
    {
        ds_map_replace(other.data, "Health_Restoration", 10);
        ds_map_replace(other.data, "Toxicity_Change", -0.01);
    }
    
    if (instance_exists(o_pass_skill_asceticism) && o_pass_skill_asceticism.is_open)
    {
        ds_map_replace(other.data, "Sanity_Change", 0.01);
        ds_map_replace(other.data, "Pain_Change", -0.01);
        ds_map_replace(other.data, "Morale_Change", 0.01);
    }
    
    if (instance_exists(o_pass_skill_resourcefulness) && o_pass_skill_resourcefulness.is_open)
        ds_map_replace(other.data, "Received_XP", 5);
    
    if (instance_exists(o_pass_skill_trailblazer) && o_pass_skill_trailblazer.is_open)
        ds_map_replace(other.data, "FMB", -5);
    
    if (instance_exists(o_pass_skill_huntmaster) && o_pass_skill_huntmaster.is_open)
        ds_map_replace(other.data, "CRT", 4);
}
