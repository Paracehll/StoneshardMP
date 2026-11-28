var _loyaltyTiersOrderArray = scr_caravanFollowerLoyaltyTiersGetOrder();
var _loyaltyTiersOrderArrayLength = array_length(_loyaltyTiersOrderArray);

for (var _i = 0; _i < _loyaltyTiersOrderArrayLength; _i++)
{
    var _loyaltyTierKey = _loyaltyTiersOrderArray[_i];
    var _loyaltyTierSpriteIndex = __asset_get_index("s_caravanFollowerLoyalty_" + _loyaltyTierKey);
    
    if (_loyaltyTierSpriteIndex != -1)
    {
        var _loyaltyTierSpriteWidth = sprite_get_width(_loyaltyTierSpriteIndex);
        var _loyaltyTierSpriteHeight = sprite_get_height(_loyaltyTierSpriteIndex);
        var _loyaltyTierPercent = scr_caravanFollowerLoyaltyTierGetProgress(_loyaltyTierKey, loyalty) / 100;
        array_push(loyaltyTiersDataArray, floor(_loyaltyTierSpriteWidth * _loyaltyTierPercent), _loyaltyTierSpriteIndex, _loyaltyTierSpriteWidth, _loyaltyTierSpriteHeight);
    }
}

loyaltyTiersDataArrayLength = array_length(loyaltyTiersDataArray);
loyaltyText = string(loyalty) + "%";
