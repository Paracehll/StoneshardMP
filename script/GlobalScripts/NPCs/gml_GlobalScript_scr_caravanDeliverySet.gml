function scr_caravanDeliverySet(arg0)
{
    ds_map_set(global.caravanDataMap, "deliveryLocationKey", arg0);
    ds_map_set(global.caravanDataMap, "deliveryTimestamp", scr_timeGetTimestamp());
}
