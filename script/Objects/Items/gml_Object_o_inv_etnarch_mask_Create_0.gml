event_inherited();
scr_consum_atr(342);
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

if (object_is_ancestor(object_index, o_inv_slot_parent))
    alarm[11] = shineDelay;

execute = function()
{
    if (ds_map_find_value_ext(data, "use_kd", 0) == 0)
    {
        var _name = scr_actionsLogGetName(id);
        
        with (o_player)
        {
            HP = 1;
            scr_restore_hp(id, 0.2 * max_hp, _name);
            scr_restore_mp(id, 0.35 * max_mp, _name);
        }
        
        ds_map_set(data, "use_kd", 24);
        scr_characterStatsUpdateAdd("deathTricked", 1);
        var _timestamp = scr_timeGetTimestamp();
        ds_map_replace(data, "Timestamp", _timestamp);
    }
};

loot_array = array_create(0);
slot = "Head";
isOpen = 1;
char_sprite = 13779;
var _headKey = scr_atr("Head");

switch (_headKey)
{
    case "s_JogrimHead":
        char_sprite = 15183;
        break;
    
    case "s_ArnaHead":
        char_sprite = 15127;
        break;
    
    case "s_JonnaHead":
        char_sprite = 5447;
        break;
    
    case "s_DirwinHead":
        char_sprite = 188;
        break;
    
    case "s_VelmirHead":
        char_sprite = 12338;
        break;
}

drop_gui_sound = 1033;
pickup_sound = 1028;
can_equip = true;

enum UnknownEnum
{
    Value_7 = 7
}
