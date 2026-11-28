event_inherited();
var _id = id;

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "CRT", 9);
    ds_map_add(other.data, "Healing_Received", 33);
    ds_map_add(other.data, "Abilities_Energy_Cost", -33);
}

buff_snd = -4;
effectID = scr_onUnitEffectCreate(target, 5137, -151, 0, 0, true);
