if (!is_open)
{
    scr_caravanUpgradeOpen(key);
    
    with (instance_create_depth(-50, -50, depth - 1, o_skill_ico_open_effect))
    {
        owner = other.id;
        sprite_index = other.sprite_index;
        spriteFrame = 9558;
        audio_play_sound(snd_caravan_upgrade, 1, 0);
    }
    
    for (var _i = 0; _i < itemsArrayLength; _i += 2)
    {
        var _itemIndex = itemsArray[_i];
        var _itemsCount = itemsArray[_i + 1];
        
        repeat (_itemsCount)
            scr_delete_item(_itemIndex);
    }
    
    is_open = true;
    can_learn = false;
    
    with (o_caravanUpgrade)
        event_user(1);
    
    with (o_player)
    {
        scr_atr_set_simple("localX", x);
        scr_atr_set_simple("localY", y);
    }
    
    with (o_fogrender)
        event_user(1);
    
    global.position_tag = "caravan";
    scr_smoothRoomChange(room, [4], room_speed / 2, true, room_speed / 2);
}
