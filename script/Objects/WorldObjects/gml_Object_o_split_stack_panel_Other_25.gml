var _itemID = owner;
var _itemStack = _itemID.stack;

if (!_itemID.can_stack)
    _itemStack = _itemID.charge;

with (scr_guiCreateContainer(id, 6778, depth - 1))
{
    scr_guiLayoutOffsetUpdate(id, (other.contentAreaX + (other.contentAreaWidth / 2)) - (sprite_width / 2), (other.contentAreaY + (other.contentAreaHeight / 2)) - (sprite_height / 2));
    owner = other.id;
    var _valueMin = 1;
    var _valueMax = _itemStack - 1;
    slider = scr_guiCreateInteractive(id, 3542, depth - 1, 0, 0, 15);
    
    with (slider)
    {
        itemID = _itemID;
        valueMin = _valueMin;
        valueMax = _valueMax;
        fixed = true;
        fixedSteps = _itemStack - 2;
        positionPercent = 0.5;
        event_user(1);
    }
}

if (global.inv_select)
{
    with (o_inv_slot)
    {
        if (select)
        {
            scr_item_select(false);
            scr_item_placed();
            break;
        }
    }
}
