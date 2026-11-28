name = ds_list_find_value(global.npc_constant_name, 144);
check_every_turn = true;

scriptEvent = function()
{
    if (scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTagRoom(410)))
        instance_destroy();
};
