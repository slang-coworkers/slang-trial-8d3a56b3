// optix-geometry-index.slang

//TEST:SIMPLE(filecheck=CHECK): -target cuda -entry closest_hit -stage closesthit
//TEST:SIMPLE(filecheck=CHECK-PTX): -target ptx -entry closest_hit -stage closesthit

struct Payload
{
    uint geometry_index;
};

[shader("closesthit")]
void closest_hit(inout Payload payload, BuiltInTriangleIntersectionAttributes attributes)
{
    // CHECK: optixGetSbtGASIndex
    // CHECK-PTX: _optix_read_sbt_gas_idx
    payload.geometry_index = GeometryIndex();
}
