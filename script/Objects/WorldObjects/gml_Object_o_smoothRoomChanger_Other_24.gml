var _loadingImageIndex = -4;
var _loadingOwnerObject = -4;
var _loadingText = "N/A";
var _loadingDelay = -1;

if (instance_exists(o_loading))
{
    with (o_loading)
    {
        _loadingOwnerObject = ownerObject;
        _loadingText = text;
        _loadingDelay = alarm[0];
        _loadingImageIndex = image_index;
    }
}

audio_stop_all();

with (o_player)
{
    create_corpse = false;
    instance_destroy();
}

with (o_unit)
    persistent = false;

instance_destroy(o_NPC, false);
scr_guiBaseContainersClear();
scr_escapeButtonListClear();
instance_destroy(o_fullscreen_effects);
instance_destroy(o_time_controller);
instance_destroy(o_actionsLog);
instance_destroy(o_music_controller);
scr_glmap_destroy();
scr_saveDataMapDestroy();
scr_sessionDataDestroy();
overlay = scr_guiCreateSimple(global.guiBaseContainerVisible, 4019);

with (overlay)
    image_alpha = 1;

if (_loadingImageIndex != -4)
{
    with (scr_loadingCreate(_loadingOwnerObject, _loadingText, _loadingDelay))
        image_index = _loadingImageIndex;
}
