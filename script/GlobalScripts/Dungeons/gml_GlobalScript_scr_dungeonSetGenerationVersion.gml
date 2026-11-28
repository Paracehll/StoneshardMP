function scr_dungeonSetGenerationVersion(arg0)
{
    if (0 || global.playerGridX == -4)
        global.generatorVersionPrologue = arg0;
    else
        scr_globaltile_dungeon_set("generatorVersion", arg0);
}
