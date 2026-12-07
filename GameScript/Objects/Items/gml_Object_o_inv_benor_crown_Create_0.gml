event_inherited();
scr_consum_atr(342);
is_execute = false;
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));

if (object_is_ancestor(object_index, o_inv_slot_parent))
    alarm[11] = shineDelay;

scr_consum_attribute_simple_add("Fortitude", 15);
scr_consum_attribute_simple_add("Abilities_Energy_Cost", -5);
scr_consum_attribute_simple_add("Magic_Power", 5);
slot = "Head";
isOpen = 1;
char_sprite = 12320;
var _headKey = scr_atr("Head");

switch (_headKey)
{
    case "s_JogrimHead":
        char_sprite = 2907;
        break;
    
    case "s_ArnaHead":
        char_sprite = 6671;
        break;
    
    case "s_JonnaHead":
        char_sprite = 13210;
        break;
    
    case "s_DirwinHead":
        char_sprite = 1182;
        break;
    
    case "s_VelmirHead":
        char_sprite = 12743;
        break;
}

drop_gui_sound = 1121;
pickup_sound = 1122;
can_equip = true;

enum UnknownEnum
{
    Value_7 = 7
}
