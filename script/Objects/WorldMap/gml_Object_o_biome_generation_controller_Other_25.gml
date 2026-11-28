with (instance_create_depth(-50, -50, 0, o_smoke))
{
    if (scr_globaltile_situation_exists("pest"))
    {
        force = true;
        particleTypesArray = [global.deathWindParticle1, global.deathWindParticle2, global.deathWindParticle3, global.deathWindParticle4];
        particleTypesArrayLength = 4;
        maxParticlesMultiplier = 0.1;
    }
}

if (!scr_globalmapIsBorder(global.playerGridX, global.playerGridY))
{
    scr_locationRoomPresetLoaderCreate(scr_locationGenerateTag(), scr_locationRoomGenerateTag(), "default");
    scr_locationRoomPresetSaverCreate(scr_locationGenerateTag(), scr_locationRoomGenerateTag(), "default");
}

scr_locationRoomEntityInitDataReset();

with (o_presset_town_encounter)
{
    randomize();
    event_user(15);
    random_set_seed(999);
    event_user(0);
    randomize();
}

if (!(0 || global.playerGridX == -4))
{
    var _caravanGridX = scr_caravanPositionGetX();
    var _caravanGridY = scr_caravanPositionGetY();
    
    if (_caravanGridX == global.playerGridX && _caravanGridY == global.playerGridY)
    {
        instance_create_depth(-50, -50, 0, o_caravanLoader);
        instance_create_depth(-50, -50, 0, o_caravanSaver);
    }
    
    if (scr_globaltile_get("caravanRemains", global.playerGridX, global.playerGridY, false))
        instance_create_depth(-50, -50, 0, o_caravanRemainsLoader);
}

with (o_broken_stuff)
    event_user(10);

with (o_interactive_stuff)
    event_user(10);

instance_create_depth(-50, -50, 0, o_abstract_player);
