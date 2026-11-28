event_inherited();
time_period = 0;
time_period_text_debug = "night";
contract_faction = -4;
pregen_array = array_create(0);
var can_generate = false;
contract_list = global.contractsDataList;

if (!(0 || global.playerGridX == -4) && !global.is_load_game)
{
    distance_dungeon_is_init = false;
    event_user(1);
}

distance_dungeon_is_init = true;
pregen_array = array_create(0);
contract_refesh = 0;
contract_village = "all";
event_user(4);
