surface_free(surf);
surface_free(lightSurface);
surface_free(lightBufferSurface1);
surface_free(lightBufferSurface2);
lightObjectsList = __dsDebuggerListDestroy(lightObjectsList);
lightMaterialList = __dsDebuggerListDestroy(lightMaterialList);
lightDepthOrderList = __dsDebuggerListDestroy(lightDepthOrderList);
lightDepthOrderAlphaList = __dsDebuggerListDestroy(lightDepthOrderAlphaList);
