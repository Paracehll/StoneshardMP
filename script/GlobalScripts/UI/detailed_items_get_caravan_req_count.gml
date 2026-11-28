function detailed_items_get_caravan_req_count(arg0, arg1)
{
    var _upgradeKey = arg0;
    var _idName = arg1;
    var _cleanName = string_replace(_idName, "o_inv_", "");
    
    switch (_upgradeKey + "_" + _cleanName)
    {
        case "Workbench_caravan_workbench":
            return 1;
        
        case "Workbench_nails":
            return 2;
        
        case "Pot_caravan_pot":
            return 1;
        
        case "Pot_ladle":
            return 1;
        
        case "Pot_coal":
            return 2;
        
        case "Alchemy_caravan_alchemy":
            return 1;
        
        case "Foraging_caravan_foraging":
            return 1;
        
        case "Foraging_shovel":
            return 1;
        
        case "Foraging_Sickle":
            return 1;
        
        case "Coop_caravan_coop":
            return 1;
        
        case "Coop_comm_wheat":
            return 1;
        
        case "Coop_wooden_bucket":
            return 1;
        
        case "Spices_caravan_spices":
            return 1;
        
        case "Spices_ginger":
            return 2;
        
        case "Spices_peppermint":
            return 2;
        
        case "Spices_leek":
            return 2;
        
        case "Spices_garlic":
            return 2;
        
        case "Spices_onion":
            return 2;
        
        case "ShrineHuman_caravan_shrine_Human":
            return 1;
        
        case "ShrineHuman_church_candle":
            return 1;
        
        case "ShrineHuman_bell":
            return 1;
        
        case "ShrineDwarf_caravan_shrine_Dwarf":
            return 1;
        
        case "ShrineDwarf_skull":
            return 1;
        
        case "ShrineDwarf_candleend":
            return 1;
        
        case "ShrineElf_caravan_shrine_Elf":
            return 1;
        
        case "ShrineElf_incense":
            return 1;
        
        case "Tent2_caravan_tent2":
            return 1;
        
        case "Tent2_rope":
            return 1;
        
        case "Tent2_thread":
            return 1;
        
        case "Tent2_straw":
            return 2;
        
        case "Dummy_caravan_dummy":
            return 1;
        
        case "Dummy_straw":
            return 2;
        
        case "Incense_caravan_incense":
            return 1;
        
        case "Incense_censer":
            return 1;
        
        case "Incense_incense":
            return 2;
        
        case "Tent3_caravan_tent3":
            return 1;
        
        case "Tent3_rope":
            return 1;
        
        case "Tent3_thread":
            return 1;
        
        case "Tent3_straw":
            return 3;
        
        case "Herbs_caravan_herbs":
            return 1;
        
        case "Herbs_mindwort":
            return 2;
        
        case "Herbs_thyme":
            return 2;
        
        case "Herbs_burnet":
            return 2;
        
        case "Wheels2_caravan_wheels2":
            return 1;
        
        case "Wheels2_oil":
            return 1;
        
        case "Wheels2_Carpenter Hammer":
            return 1;
        
        case "Chest2_caravan_chest2":
            return 1;
        
        case "Chest2_rope":
            return 1;
        
        case "Chest2_nails":
            return 3;
        
        case "Horses2_caravan_horses2":
            return 1;
        
        case "Horses2_nails":
            return 2;
        
        case "Horses2_horseshoe":
            return 8;
        
        case "Wheels3_caravan_wheels3":
            return 1;
        
        case "Wheels3_oil":
            return 2;
        
        case "Wheels3_nails":
            return 4;
        
        case "Chest3_caravan_chest3":
            return 1;
        
        case "Chest3_rope":
            return 2;
        
        case "Chest3_nails":
            return 4;
        
        case "Horses3_caravan_horses3":
            return 1;
        
        case "Horses3_cloth":
            return 1;
        
        case "Horses3_rope":
            return 1;
        
        case "Chest4_caravan_chest4":
            return 1;
        
        case "Chest4_rope":
            return 3;
        
        case "Chest4_nails":
            return 5;
        
        case "Flagpole_caravan_flagpole":
            return 1;
        
        case "Pigeon_caravan_pigeon":
            return 1;
        
        case "Pigeon_comm_wheat":
            return 1;
        
        case "Pigeon_wooden_bucket":
            return 1;
        
        case "Network_caravan_network":
            return 1;
        
        case "Rep_caravan_rep":
            return 1;
        
        case "Info_caravan_info":
            return 1;
        
        case "Trade_caravan_trade":
            return 1;
    }
    
    return 1;
}
