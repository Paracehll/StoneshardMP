function scr_village_reputation_perks_apply(arg0)
{
    var _perksArrayLength = array_length(arg0);
    var _equipMaxLevelModifier = 0;
    var _stockSizeModifier = 0;
    var _buyingPricesModifier = 0;
    var _sellingPricesModifier = 0;
    
    for (var _i = 0; _i < _perksArrayLength; _i++)
    {
        var _perkKey = arg0[_i];
        
        switch (_perkKey)
        {
            case "goodLoot1":
                if (scr_is_brynn())
                    _equipMaxLevelModifier = 6;
                else
                    _equipMaxLevelModifier = 4;
                
                break;
            
            case "goodLoot2":
                if (scr_is_brynn())
                    _equipMaxLevelModifier = 10;
                else
                    _equipMaxLevelModifier = 6;
                
                break;
            
            case "badLoot1":
                _equipMaxLevelModifier = -2;
                break;
            
            case "badLoot2":
                _equipMaxLevelModifier = -4;
                break;
            
            case "goodPrices1":
                _sellingPricesModifier = -10;
                break;
            
            case "goodPrices2":
                _buyingPricesModifier = 2.5;
                _sellingPricesModifier = -15;
                break;
            
            case "goodPrices3":
                _buyingPricesModifier = 5;
                _sellingPricesModifier = -20;
                break;
            
            case "badPrices1":
                _buyingPricesModifier = -5;
                _sellingPricesModifier = 20;
                break;
            
            case "badPrices2":
                _buyingPricesModifier = -10;
                _sellingPricesModifier = 50;
                break;
            
            case "goodStock1":
                _stockSizeModifier = 15;
                break;
            
            case "goodStock2":
                _stockSizeModifier = 30;
                break;
            
            case "advances1":
                break;
            
            case "advances2":
                break;
            
            case "goodRewards":
                break;
            
            case "commonCause":
                break;
            
            case "uniqueItems1":
                break;
            
            case "uniqueQuest":
                break;
        }
    }
    
    if (change_stock)
        Equipment_Tier_Max += _equipMaxLevelModifier;
    
    Default_Stock *= ((100 + _stockSizeModifier) / 100);
    BP_Mod += _buyingPricesModifier;
    SP_Mod += _sellingPricesModifier;
}
