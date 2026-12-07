function scr_trade_material_BP(arg0)
{
    var _price = 0;
    var _material = Material;
    
    with (arg0)
    {
        switch (_material)
        {
            case "gold":
                _price += Gold_BP;
                break;
                break;
            
            case "silver":
                _price += Silver_BP;
                break;
                break;
            
            case "metal":
                _price += Metal_BP;
                break;
                break;
            
            case "leather":
                _price += Leather_BP;
                break;
                break;
            
            case "cloth":
                _price += Cloth_BP;
                break;
                break;
            
            case "wood":
                _price += Wood_BP;
                break;
                break;
            
            case "gem":
                _price += Gem_BP;
                break;
                break;
        }
    }
    
    return _price;
}

function scr_trade_material_BP_mod(arg0)
{
    var _price = 0;
    var _material = Material;
    
    with (arg0)
    {
        switch (_material)
        {
            case "gold":
                _price += Gold_BP_Mod;
                break;
                break;
            
            case "silver":
                _price += Silver_BP_Mod;
                break;
                break;
            
            case "metal":
                _price += Metal_BP_Mod;
                break;
                break;
            
            case "leather":
                _price += Leather_BP_Mod;
                break;
                break;
            
            case "cloth":
                _price += Cloth_BP_Mod;
                break;
                break;
            
            case "wood":
                _price += Wood_BP_Mod;
                break;
                break;
            
            case "gem":
                _price += Gem_BP_Mod;
                break;
                break;
        }
    }
    
    return _price;
}

function scr_trade_material_SP_mod(arg0)
{
    var _price = 0;
    var _material = Material;
    
    with (arg0)
    {
        switch (_material)
        {
            case "gold":
                _price += Gold_SP_Mod;
                break;
                break;
            
            case "silver":
                _price += Silver_SP_Mod;
                break;
                break;
            
            case "metal":
                _price += Metal_SP_Mod;
                break;
                break;
            
            case "leather":
                _price += Leather_SP_Mod;
                break;
                break;
            
            case "cloth":
                _price += Cloth_SP_Mod;
                break;
                break;
            
            case "wood":
                _price += Wood_SP_Mod;
                break;
                break;
            
            case "gem":
                _price += Gem_SP_Mod;
                break;
                break;
        }
    }
    
    return _price;
}
