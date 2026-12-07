event_inherited();
bFatigue_Gain = 33;
bHunger_Resistance = 33;

with (o_inventory)
{
    if (!is_start_equipment)
    {
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            other.HP = other.max_hp * 0.7;
            ds_map_replace(global.characterDataMap, "AP", 0);
            ds_map_replace(global.characterDataMap, "SP", 0);
            ds_map_replace(global.characterDataMap, "bVSN", -1);
            ds_map_replace(global.characterDataMap, "Received_XP", 125);
            scr_injuryChange(other.id, "rlegs", -33);
            scr_hunger_change(25);
            scr_thirsty_change(25);
            
            with (scr_equip("Rusted Shackles", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 25);
            
            with (scr_equip("Tattered Rags", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 40);
        }
        else
        {
            scr_load_player();
        }
        
        with (other.id)
            alarm[11] = 3;
    }
    
    is_start_equipment = true;
}

enum UnknownEnum
{
    Value_1 = 1
}
