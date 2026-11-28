event_inherited();

if (ownerIsPlayer)
{
    spriteIndexGloveLeft = -1;
    imageIndexGloveLeft = -1;
    spriteIndexGloveRight = -1;
    imageIndexGloveRight = -1;
    
    if (scr_is_rest(owner))
    {
        spriteIndexNextStart = 2323;
        spriteIndexNextBase = 15657;
        spriteIndexNextEnd = 3057;
        spriteIndexNextEndNoDmg = 8636;
        spriteIndexNext3Turns = 972;
        spriteIndexNext2Turns = 2256;
        spriteIndexNext1Turns = 6084;
    }
    else if (scr_check_twohanded(owner))
    {
        spriteIndexNextStart = 17209;
        spriteIndexNextBase = 13086;
        spriteIndexNextEnd = 12719;
        spriteIndexNextEndNoDmg = 5263;
        spriteIndexNext3Turns = 16894;
        spriteIndexNext2Turns = 16713;
        spriteIndexNext1Turns = 15567;
    }
    else
    {
        var _leftHandTorchID = scr_player_equipped_get(1136, 4780);
        var _leftHandTorchObjectIndex = (_leftHandTorchID == -4) ? -1 : _leftHandTorchID.object_index;
        var _leftHandHasTorch = _leftHandTorchObjectIndex != -1;
        var _rightHandTorchID = scr_player_equipped_get(1136, 4778);
        var _rightHandTorchObjectIndex = (_rightHandTorchID == -4) ? -1 : _rightHandTorchID.object_index;
        var _rightHandHasTorch = _rightHandTorchObjectIndex != -1;
        
        if (_leftHandHasTorch)
        {
            spriteIndexGloveLeft = 9193;
            
            if (object_is(_leftHandTorchObjectIndex, 1711))
                imageIndexGloveLeft = 4;
            else if (object_is(_leftHandTorchObjectIndex, 5060))
                imageIndexGloveLeft = 6;
            else if (object_is(_leftHandTorchObjectIndex, 5252))
                imageIndexGloveLeft = 8;
            else if (object_is(_leftHandTorchObjectIndex, 2043))
                imageIndexGloveLeft = 10;
        }
        
        if (_rightHandHasTorch)
        {
            spriteIndexGloveRight = 9193;
            
            if (object_is(_rightHandTorchObjectIndex, 1711))
                imageIndexGloveRight = 5;
            else if (object_is(_rightHandTorchObjectIndex, 5060))
                imageIndexGloveRight = 7;
            else if (object_is(_rightHandTorchObjectIndex, 5252))
                imageIndexGloveRight = 9;
            else if (object_is(_rightHandTorchObjectIndex, 2043))
                imageIndexGloveRight = 11;
        }
        
        if (_leftHandHasTorch && _rightHandHasTorch)
        {
            spriteIndexNextStart = 13199;
            spriteIndexNextBase = 10838;
            spriteIndexNextEnd = 2181;
            spriteIndexNextEndNoDmg = 7359;
            spriteIndexNext3Turns = 298;
            spriteIndexNext2Turns = 16262;
            spriteIndexNext1Turns = 4325;
        }
        else if (_leftHandHasTorch && !_rightHandHasTorch)
        {
            spriteIndexNextStart = 8497;
            spriteIndexNextBase = 9124;
            spriteIndexNextEnd = 2691;
            spriteIndexNextEndNoDmg = 16812;
            spriteIndexNext3Turns = 897;
            spriteIndexNext2Turns = 591;
            spriteIndexNext1Turns = 3458;
        }
        else if (!_leftHandHasTorch && _rightHandHasTorch)
        {
            spriteIndexNextStart = 3639;
            spriteIndexNextBase = 1886;
            spriteIndexNextEnd = 5702;
            spriteIndexNextEndNoDmg = 16399;
            spriteIndexNext3Turns = 12733;
            spriteIndexNext2Turns = 16920;
            spriteIndexNext1Turns = 5809;
        }
        else
        {
            spriteIndexNextStart = 11338;
            spriteIndexNextBase = 16551;
            spriteIndexNextEnd = 11527;
            spriteIndexNextEndNoDmg = 864;
            spriteIndexNext3Turns = 12533;
            spriteIndexNext2Turns = 5159;
            spriteIndexNext1Turns = 16725;
        }
    }
}
else
{
    spriteIndexNextStart = 1756;
    spriteIndexNextBase = 14212;
    spriteIndexNextEnd = 928;
    spriteIndexNextEndNoDmg = 15399;
    spriteIndexNext3Turns = 7405;
    spriteIndexNext2Turns = 17079;
    spriteIndexNext1Turns = 7733;
}
