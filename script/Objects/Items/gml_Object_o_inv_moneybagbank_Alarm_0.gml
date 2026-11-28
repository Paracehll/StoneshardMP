var spritestring = "";

switch (object_index)
{
    case o_inv_moneybagbank:
    default:
        spritestring = "s_inv_moneybagbank";
        break;
}

var OrigIndex = asset_get_index(spritestring);

if (s_index == OrigIndex)
{
    var newidx = irandom_range(0, 9);
    var colourspritestring = ds_map_find_value(data, "colourspritestring");
    
    if (!__is_undefined(colourspritestring))
    {
        s_index = asset_get_index(colourspritestring);
        ds_map_replace(data, "s_index", s_index);
    }
    else
    {
        switch (newidx)
        {
            case 1:
                spritestring += "Black";
                break;
            
            case 2:
                spritestring += "Blue";
                break;
            
            case 3:
                spritestring += "Gold";
                break;
            
            case 4:
                spritestring += "Green";
                break;
            
            case 5:
                spritestring += "Grey";
                break;
            
            case 6:
                spritestring += "Ice";
                break;
            
            case 7:
                spritestring += "Pink";
                break;
            
            case 8:
                spritestring += "Psi";
                break;
            
            case 9:
                spritestring += "Red";
                break;
            
            default:
                spritestring += "Original";
                break;
        }
        
        s_index = asset_get_index(spritestring);
        ds_map_replace(data, "s_index", s_index);
        ds_map_replace(data, "colourspritestring", spritestring);
    }
}

if (global.reset_bankpurse_tints)
{
    s_index = OrigIndex;
    ds_map_replace(data, "s_index", s_index);
}

event_inherited();
