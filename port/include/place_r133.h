/* Round 133f: a fighter's place on the map. Pure: no game types (port/tests/r133/test_place_r133.c). */
#ifndef PLACE_R133_H
#define PLACE_R133_H
/* 1 = a number, and not farther than `far` (a NaN fails every comparison). */
static inline int place_num(float v, float far_) { return v > -far_ && v < far_; }
/* 1 = this record of a technique's stage table (x, y, z, yaw in degrees) can be a place. */
static inline int place_rec_ok(const float *r) {
    return place_num(r[0], 20000.0f) && place_num(r[1], 20000.0f) && place_num(r[2], 20000.0f) && place_num(r[3], 3600.0f);
}
/* 1 = record i is inside its table: words = the technique file's header, whose entry 3 the table is. */
static inline int place_rec_inside(const unsigned *words, int i) {
    unsigned a = words[3], b = words[4];
    return i >= 0 && (b <= a || (unsigned)i < (b - a) / 16u); /* (b <= a: the header does not say) */
}
/* pose: a fighter's 0xF0 bytes (position, angles, .. heading and speeds in its first 0xA0). 1 = all numbers, on the map. */
static inline int place_pose_ok(const float *pose) {
    int i;
    for (i = 0; i < 40; i++) if (!place_num(pose[i], i < 3 ? 1.0e5f : 1.0e8f)) return 0;
    return 1;
}
#endif
