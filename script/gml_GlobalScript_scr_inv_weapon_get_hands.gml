function scr_inv_weapon_get_hands(arg0)
{
    switch (arg0)
    {
        case "2hsword":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "2haxe":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "2hmace":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "2hStaff":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "crossbow":
            character_sprite_hands = 2;
            hands = 2;
            haveAmmunitionSlot = true;
            ammunitionType = "bolt";
            isCrossbow = true;
            break;
        
        case "bow":
            character_sprite_hands = 1;
            hands = 2;
            haveAmmunitionSlot = true;
            ammunitionType = "arrow";
            break;
        
        case "sling":
            character_sprite_hands = (subtype == "sling") ? 1 : 2;
            hands = 2;
            haveAmmunitionSlot = true;
            ammunitionType = "sling_ammo";
            isSling = true;
            break;
        
        case "spear":
            character_sprite_hands = 1;
            hands = 2;
            break;
        
        default:
            character_sprite_hands = 1;
            hands = 1;
            break;
    }
    
    switch (ds_map_find_value(data, "idName"))
    {
        case "Chain":
            character_sprite_hands = 1;
            hands = 2;
            break;
        
        case "Pickaxe":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "Broom":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "Shackles":
            character_sprite_hands = 2;
            hands = 2;
            break;
        
        case "Lute":
            character_sprite_hands = 1;
            hands = 2;
            break;
        
        case "Peasant Scythe":
            character_sprite_hands = 1;
            hands = 2;
            break;
    }
}
