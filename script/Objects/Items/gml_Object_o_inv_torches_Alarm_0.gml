event_inherited();
var _race_key = string_lower(scr_atr("raceKey"));

if (char_sprite_torch_name == "N/A")
    char_sprite_torch_name = idName;

if (char_sprite_fire_name == "N/A")
    char_sprite_fire_name = idName;

if (char_sprite_fire_belt_name == "N/A")
    char_sprite_fire_belt_name = idName;

s_index_torch = s_index;
s_index_torch_lit = sprite_get_index(sprite_get_name(s_index_torch) + "_lit", s_index_torch);
char_sprite_torch = sprite_get_index("s_char_" + char_sprite_torch_name + "_" + _race_key);
char_sprite_torch_mask = sprite_get_index(sprite_get_name(char_sprite_torch) + "_mask", -4);
char_sprite_torch_lit = sprite_get_index("s_char_" + char_sprite_torch_name + "_" + _race_key + "_lit", char_sprite_torch);
char_sprite_torch_lit_mask = sprite_get_index(sprite_get_name(char_sprite_torch_lit) + "_mask", -4);
char_sprite_fire = sprite_get_index("s_char_" + char_sprite_fire_name + "_fire");
char_sprite_fire_belt = sprite_get_index("s_char_" + char_sprite_fire_belt_name + "_fire_belt");
char_sprite = char_sprite_torch;
char_sprite_mask = char_sprite_torch_mask;
use_text = ds_list_find_value(global.context_menu, 71);

if (is_new && Blunt_Damage)
    scr_consum_add_damage("Blunt_Damage", Blunt_Damage);

if (ds_map_find_value(data, "is_fire") == true)
    scr_torch_on(true);
