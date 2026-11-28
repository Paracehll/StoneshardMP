event_inherited();

if (global.permadeathMode)
    scr_steam_achivment("Yeah,_RIP");

inside_particles = 5765;
scr_blood_emit(11 + random(5), 12 + random(13), random(360), 10);
alarm[1] = room_speed;
alarm[2] = 1;
var xoff = 24;
var yoff = 30;
var _shield = 9502;

with (o_inv_left_hand)
{
    if (children > 0)
    {
    }
}

var _armor = 9502;

with (o_inv_armor)
{
    if (children > 0)
    {
        with (children)
            _armor = scr_item_get_asset(idName, "corpse_sprite");
        
        sprite_set_offset(_armor, xoff, yoff);
    }
}

var _boots = 9502;

with (o_inv_boots)
{
    if (children > 0)
    {
        with (children)
            _boots = scr_item_get_asset(idName, "corpse_sprite");
        
        sprite_set_offset(_boots, xoff, yoff);
    }
}

var _helm = 9502;

with (o_inv_head)
{
    if (children > 0)
    {
        with (children)
            _helm = scr_item_get_asset(idName, "corpse_sprite");
        
        sprite_set_offset(_helm, xoff, yoff);
    }
}

var _arms = 9502;

with (o_inv_gloves)
{
    if (children > 0)
    {
        with (children)
            _arms = scr_item_get_asset(idName, "corpse_sprite");
        
        sprite_set_offset(_arms, xoff, yoff);
    }
}

armor = _armor;
shield = _shield;
boots = _boots;
arms = _arms;
helm = _helm;
