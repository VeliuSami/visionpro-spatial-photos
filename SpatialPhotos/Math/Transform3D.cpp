#include "Transform3D.h"
#include <cmath>

SPVec3 sp_arc_position(float radius, float angleRadians, float height) {
    SPVec3 position;
    position.x = radius * std::sin(angleRadians);
    position.y = height;
    position.z = -radius * std::cos(angleRadians);
    return position;
}
