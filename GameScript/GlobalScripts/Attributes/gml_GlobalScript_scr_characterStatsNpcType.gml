function scr_characterStatsNpcType()
{
    if (!(0 || global.playerGridX == -4))
    {
        var _npc_type = scr_atr("npcTypeList");
        
        if (ds_list_find_index(_npc_type, id_name) < 0)
        {
            ds_list_add(_npc_type, id_name);
            scr_characterStatsUpdateAdd("npcFound", 1);
        }
    }
}
