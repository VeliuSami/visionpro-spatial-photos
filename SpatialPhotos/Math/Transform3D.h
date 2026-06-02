#pragma once

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    float x;
    float y;
    float z;
} SPVec3;

/// Places items on a gentle arc in front of the viewer (radians).
SPVec3 sp_arc_position(float radius, float angleRadians, float height);

#ifdef __cplusplus
}
#endif
