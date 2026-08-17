// Pixel-art upscalers. See scalers.hpp.
//
// Carried over from the SEIZE4DosBox viewer with the interface adapted;
// the algorithms are the well-known published ones.
#include "scalers.hpp"

#include <cstdlib>
#include <cstring>

namespace lw {
namespace {


static inline uint32_t px_at(const uint32_t *src, int w, int h, int x, int y)
{
    if (x < 0) x = 0; else if (x >= w) x = w - 1;
    if (y < 0) y = 0; else if (y >= h) y = h - 1;
    return src[(size_t)y * w + x];
}

static inline uint32_t blend_w(uint32_t dst, uint32_t src, int weight)
{
    if (weight <= 0) return dst;
    if (weight >= 256) return src;
    uint32_t rb_d = dst & 0x00FF00FFu, g_d = dst & 0x0000FF00u;
    uint32_t rb_s = src & 0x00FF00FFu, g_s = src & 0x0000FF00u;
    uint32_t rb = ((rb_d * (256 - weight) + rb_s * weight) >> 8) & 0x00FF00FFu;
    uint32_t g = ((g_d * (256 - weight) + g_s * weight) >> 8) & 0x0000FF00u;
    return 0xFF000000u | rb | g;
}

static inline uint32_t mix2(uint32_t a, uint32_t b) { return blend_w(a, b, 128); }

static inline uint32_t mix4(uint32_t a, uint32_t b, uint32_t c, uint32_t d)
{
    return mix2(mix2(a, b), mix2(c, d));
}

static void nearest(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++)
        memcpy(dst + (size_t)y * pitch, src + (size_t)y * w, (size_t)w * 4);
}

static void scale2x(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++) {
        uint32_t *o0 = dst + (size_t)(y * 2) * pitch;
        uint32_t *o1 = o0 + pitch;
        for (int x = 0; x < w; x++) {
            uint32_t e = px_at(src, w, h, x, y);
            uint32_t b = px_at(src, w, h, x, y - 1);
            uint32_t d = px_at(src, w, h, x - 1, y);
            uint32_t f = px_at(src, w, h, x + 1, y);
            uint32_t hh = px_at(src, w, h, x, y + 1);
            uint32_t e0 = e, e1 = e, e2 = e, e3 = e;
            if (b != hh && d != f) {
                e0 = (d == b) ? d : e;
                e1 = (b == f) ? f : e;
                e2 = (d == hh) ? d : e;
                e3 = (hh == f) ? f : e;
            }
            o0[x * 2] = e0; o0[x * 2 + 1] = e1;
            o1[x * 2] = e2; o1[x * 2 + 1] = e3;
        }
    }
}

static void scale3x(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++) {
        uint32_t *o0 = dst + (size_t)(y * 3) * pitch;
        uint32_t *o1 = o0 + pitch;
        uint32_t *o2 = o1 + pitch;
        for (int x = 0; x < w; x++) {
            uint32_t a = px_at(src, w, h, x - 1, y - 1), b = px_at(src, w, h, x, y - 1),
                     c = px_at(src, w, h, x + 1, y - 1);
            uint32_t d = px_at(src, w, h, x - 1, y), e = px_at(src, w, h, x, y),
                     f = px_at(src, w, h, x + 1, y);
            uint32_t g = px_at(src, w, h, x - 1, y + 1), hh = px_at(src, w, h, x, y + 1),
                     i = px_at(src, w, h, x + 1, y + 1);
            uint32_t r[9];
            for (int k = 0; k < 9; k++) r[k] = e;
            if (b != hh && d != f) {
                r[0] = (d == b) ? d : e;
                r[1] = ((d == b && e != c) || (b == f && e != a)) ? b : e;
                r[2] = (b == f) ? f : e;
                r[3] = ((d == b && e != g) || (d == hh && e != a)) ? d : e;
                r[5] = ((b == f && e != i) || (hh == f && e != c)) ? f : e;
                r[6] = (d == hh) ? d : e;
                r[7] = ((d == hh && e != i) || (hh == f && e != g)) ? hh : e;
                r[8] = (hh == f) ? f : e;
            }
            o0[x * 3] = r[0]; o0[x * 3 + 1] = r[1]; o0[x * 3 + 2] = r[2];
            o1[x * 3] = r[3]; o1[x * 3 + 1] = r[4]; o1[x * 3 + 2] = r[5];
            o2[x * 3] = r[6]; o2[x * 3 + 1] = r[7]; o2[x * 3 + 2] = r[8];
        }
    }
}

static void eagle2x(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++) {
        uint32_t *o0 = dst + (size_t)(y * 2) * pitch;
        uint32_t *o1 = o0 + pitch;
        for (int x = 0; x < w; x++) {
            uint32_t e = px_at(src, w, h, x, y);
            uint32_t s = px_at(src, w, h, x - 1, y - 1), t = px_at(src, w, h, x, y - 1),
                     u = px_at(src, w, h, x + 1, y - 1);
            uint32_t v = px_at(src, w, h, x - 1, y), ww = px_at(src, w, h, x + 1, y);
            uint32_t xx = px_at(src, w, h, x - 1, y + 1), yy = px_at(src, w, h, x, y + 1),
                     z = px_at(src, w, h, x + 1, y + 1);
            o0[x * 2] = (v == s && s == t) ? s : e;
            o0[x * 2 + 1] = (t == u && u == ww) ? u : e;
            o1[x * 2] = (v == xx && xx == yy) ? xx : e;
            o1[x * 2 + 1] = (ww == z && z == yy) ? z : e;
        }
    }
}

static inline int sai_result(uint32_t a, uint32_t b, uint32_t c, uint32_t d)
{
    return ((a != c || a != d) ? 1 : 0) - ((b != c || b != d) ? 1 : 0);
}

static void sai2x(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++) {
        uint32_t *o0 = dst + (size_t)(y * 2) * pitch;
        uint32_t *o1 = o0 + pitch;
        for (int x = 0; x < w; x++) {
            uint32_t colorA = px_at(src, w, h, x, y), colorB = px_at(src, w, h, x + 1, y);
            uint32_t colorC = px_at(src, w, h, x, y + 1), colorD = px_at(src, w, h, x + 1, y + 1);
            uint32_t colorE = px_at(src, w, h, x - 1, y), colorF = px_at(src, w, h, x + 2, y);
            uint32_t colorG = px_at(src, w, h, x - 1, y + 1), colorH = px_at(src, w, h, x + 2, y + 1);
            uint32_t colorI = px_at(src, w, h, x, y + 2), colorJ = px_at(src, w, h, x + 1, y + 2);
            uint32_t colorK = px_at(src, w, h, x, y - 1), colorL = px_at(src, w, h, x + 1, y - 1);
            uint32_t product, product1, product2;

            if (colorA == colorD && colorB != colorC) {
                product = ((colorA == colorE && colorB == colorL) ||
                           (colorA == colorC && colorA == colorF &&
                            colorB != colorE && colorB == colorJ)) ? colorA : mix2(colorA, colorB);
                product1 = ((colorA == colorG && colorC == colorL) ||
                            (colorA == colorB && colorA == colorH &&
                             colorG != colorC && colorC == colorJ)) ? colorA : mix2(colorA, colorC);
                product2 = colorA;
            } else if (colorB == colorC && colorA != colorD) {
                product = ((colorB == colorF && colorA == colorK) ||
                           (colorB == colorE && colorB == colorD &&
                            colorA != colorF && colorA == colorI)) ? colorB : mix2(colorA, colorB);
                product1 = ((colorC == colorH && colorA == colorI) ||
                            (colorC == colorG && colorC == colorD &&
                             colorA != colorH && colorA == colorK)) ? colorC : mix2(colorA, colorC);
                product2 = colorB;
            } else if (colorA == colorD && colorB == colorC) {
                if (colorA == colorB) {
                    product = product1 = product2 = colorA;
                } else {
                    int r = 0;
                    product = mix2(colorA, colorB);
                    product1 = mix2(colorA, colorC);
                    r += sai_result(colorA, colorB, colorG, colorE);
                    r -= sai_result(colorB, colorA, colorK, colorF);
                    r -= sai_result(colorB, colorA, colorH, colorI);
                    r += sai_result(colorA, colorB, colorJ, colorL);
                    if (r > 0) product2 = colorA;
                    else if (r < 0) product2 = colorB;
                    else product2 = mix4(colorA, colorB, colorC, colorD);
                }
            } else {
                product2 = mix4(colorA, colorB, colorC, colorD);
                if (colorA == colorC && colorA == colorF && colorB != colorE && colorB == colorJ)
                    product = colorA;
                else if (colorB == colorE && colorB == colorD && colorA != colorF && colorA == colorI)
                    product = colorB;
                else product = mix2(colorA, colorB);
                if (colorA == colorB && colorA == colorH && colorG != colorC && colorC == colorJ)
                    product1 = colorA;
                else if (colorC == colorG && colorC == colorD && colorA != colorH && colorA == colorI)
                    product1 = colorC;
                else product1 = mix2(colorA, colorC);
            }
            o0[x * 2] = colorA; o0[x * 2 + 1] = product;
            o1[x * 2] = product1; o1[x * 2 + 1] = product2;
        }
    }
}

static void super2xsai(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++) {
        uint32_t *o0 = dst + (size_t)(y * 2) * pitch;
        uint32_t *o1 = o0 + pitch;
        for (int x = 0; x < w; x++) {
            uint32_t b0 = px_at(src, w, h, x - 1, y - 1), b1 = px_at(src, w, h, x, y - 1),
                     b2 = px_at(src, w, h, x + 1, y - 1), b3 = px_at(src, w, h, x + 2, y - 1);
            uint32_t c4 = px_at(src, w, h, x - 1, y), c5 = px_at(src, w, h, x, y),
                     c6 = px_at(src, w, h, x + 1, y), s2 = px_at(src, w, h, x + 2, y);
            uint32_t c1 = px_at(src, w, h, x - 1, y + 1), c2 = px_at(src, w, h, x, y + 1),
                     c3 = px_at(src, w, h, x + 1, y + 1), s1 = px_at(src, w, h, x + 2, y + 1);
            uint32_t a0 = px_at(src, w, h, x - 1, y + 2), a1 = px_at(src, w, h, x, y + 2),
                     a2 = px_at(src, w, h, x + 1, y + 2), a3 = px_at(src, w, h, x + 2, y + 2);
            uint32_t p1a, p1b, p2a, p2b;

            if (c2 == c6 && c5 != c3) {
                p2b = p1b = c2;
            } else if (c5 == c3 && c2 != c6) {
                p2b = p1b = c5;
            } else if (c5 == c3 && c2 == c6) {
                int r = 0;
                r += sai_result(c6, c5, c1, a1);
                r += sai_result(c6, c5, c4, b1);
                r += sai_result(c6, c5, a2, s1);
                r += sai_result(c6, c5, b2, s2);
                if (r > 0) p2b = p1b = c6;
                else if (r < 0) p2b = p1b = c5;
                else p2b = p1b = mix2(c5, c6);
            } else {
                if (c6 == c3 && c3 == a1 && c2 != a2 && c3 != a0)
                    p2b = mix4(c3, c3, c3, c2);
                else if (c5 == c2 && c2 == a2 && a1 != c3 && c2 != a3)
                    p2b = mix4(c2, c2, c2, c3);
                else p2b = mix2(c2, c3);

                if (c6 == c3 && c6 == b1 && c5 != b2 && c6 != b0)
                    p1b = mix4(c6, c6, c6, c5);
                else if (c5 == c2 && c5 == b2 && b1 != c6 && c5 != b3)
                    p1b = mix4(c6, c5, c5, c5);
                else p1b = mix2(c5, c6);
            }

            if (c5 == c3 && c2 != c6 && c4 == c5 && c5 != a2)
                p2a = mix2(c2, c5);
            else if (c5 == c1 && c6 == c5 && c4 != c2 && c5 != a0)
                p2a = mix2(c2, c5);
            else p2a = c2;

            if (c2 == c6 && c5 != c3 && c1 == c2 && c2 != b2)
                p1a = mix2(c2, c5);
            else if (c4 == c2 && c3 == c2 && c1 != c5 && c2 != b0)
                p1a = mix2(c2, c5);
            else p1a = c5;

            o0[x * 2] = p1a; o0[x * 2 + 1] = p1b;
            o1[x * 2] = p2a; o1[x * 2 + 1] = p2b;
        }
    }
}

static void supereagle(const uint32_t *src, int w, int h, uint32_t *dst, int pitch)
{
    for (int y = 0; y < h; y++) {
        uint32_t *o0 = dst + (size_t)(y * 2) * pitch;
        uint32_t *o1 = o0 + pitch;
        for (int x = 0; x < w; x++) {
            uint32_t b1 = px_at(src, w, h, x, y - 1), b2 = px_at(src, w, h, x + 1, y - 1);
            uint32_t c4 = px_at(src, w, h, x - 1, y), c5 = px_at(src, w, h, x, y),
                     c6 = px_at(src, w, h, x + 1, y), s2 = px_at(src, w, h, x + 2, y);
            uint32_t c1 = px_at(src, w, h, x - 1, y + 1), c2 = px_at(src, w, h, x, y + 1),
                     c3 = px_at(src, w, h, x + 1, y + 1), s1 = px_at(src, w, h, x + 2, y + 1);
            uint32_t a1 = px_at(src, w, h, x, y + 2), a2 = px_at(src, w, h, x + 1, y + 2);
            uint32_t p1a, p1b, p2a, p2b;

            if (c5 == c3 && c2 != c6) {
                p1b = p2a = c5;
                if ((c1 == c5) || (c6 == b2)) p1a = mix4(c5, c5, c5, c2);
                else p1a = mix2(c2, c5);
                if ((c6 == s2) || (c5 == a1)) p2b = mix4(c5, c5, c5, c3);
                else p2b = mix2(c5, c3);
            } else if (c2 == c6 && c5 != c3) {
                p2b = p1a = c2;
                if ((b1 == c2) || (c3 == a2)) p1b = mix4(c2, c2, c2, c5);
                else p1b = mix2(c5, c2);
                if ((c3 == a2) || (c4 == c2)) p2a = mix4(c2, c2, c2, c3);
                else p2a = mix2(c2, c3);
            } else if (c5 == c3 && c2 == c6) {
                int r = 0;
                r += sai_result(c6, c5, c1, a1);
                r += sai_result(c6, c5, c4, b1);
                r += sai_result(c6, c5, a2, s1);
                r += sai_result(c6, c5, b2, s2);
                if (r > 0) { p1b = p2a = c2; p1a = p2b = mix2(c5, c6); }
                else if (r < 0) { p1a = p2b = c5; p1b = p2a = mix2(c5, c6); }
                else { p1a = p2b = c5; p1b = p2a = c2; }
            } else {
                p1a = p2b = mix2(c5, c6);
                p1a = mix4(c5, c5, c6, p1a);
                p2b = mix4(c6, c6, c5, p2b);
                p1b = p2a = mix2(c5, c6);
                p1b = mix4(c2, c2, c5, p1b);
                p2a = mix4(c2, c2, c5, p2a);
            }
            o0[x * 2] = p1a; o0[x * 2 + 1] = p1b;
            o1[x * 2] = p2a; o1[x * 2 + 1] = p2b;
        }
    }
}

static inline unsigned yuv_dist(uint32_t a, uint32_t b)
{
    if (a == b) return 0;
    int ar = (int)((a >> 16) & 0xFF), ag = (int)((a >> 8) & 0xFF), ab = (int)(a & 0xFF);
    int br = (int)((b >> 16) & 0xFF), bg = (int)((b >> 8) & 0xFF), bb = (int)(b & 0xFF);
    int ay = (ar * 299 + ag * 587 + ab * 114) / 1000;
    int by = (br * 299 + bg * 587 + bb * 114) / 1000;
    int au = 512 + (-ar * 169 - ag * 331 + ab * 500) / 1000;
    int bu = 512 + (-br * 169 - bg * 331 + bb * 500) / 1000;
    int av = 512 + (ar * 500 - ag * 419 - ab * 81) / 1000;
    int bv = 512 + (br * 500 - bg * 419 - bb * 81) / 1000;
    int dy = ay > by ? ay - by : by - ay;
    int du = au > bu ? au - bu : bu - au;
    int dv = av > bv ? av - bv : bv - av;
    return (unsigned)(48 * dy + 7 * du + 6 * dv);
}

typedef struct {
    uint32_t pe, pi, ph, pf, pg, pc, pd, pb, f4, i4, h5, i5;
} XbrKernel;

static void xbr_kernel(const XbrKernel *k, uint32_t *n, const int *slot, int factor)
{
    if (k->pe == k->ph || k->pe == k->pf) return;
    unsigned e = yuv_dist(k->pe, k->pc) + yuv_dist(k->pe, k->pg) +
                 yuv_dist(k->pi, k->h5) + yuv_dist(k->pi, k->f4) + 4 * yuv_dist(k->ph, k->pf);
    unsigned i = yuv_dist(k->ph, k->pd) + yuv_dist(k->ph, k->i5) +
                 yuv_dist(k->pf, k->i4) + yuv_dist(k->pf, k->pb) + 4 * yuv_dist(k->pe, k->pi);
    if (e >= i) return;

    uint32_t px = (yuv_dist(k->pe, k->pf) <= yuv_dist(k->pe, k->ph)) ? k->pf : k->ph;
    int strong = (k->ph != k->pd && k->ph != k->pi && k->pf != k->pb && k->pf != k->pi) ||
                 (k->pe == k->pi && k->pf != k->f4 && k->ph != k->h5) ||
                 (k->pe == k->pg) || (k->pe == k->pc);

    unsigned ke = yuv_dist(k->pf, k->pg);
    unsigned ki = yuv_dist(k->ph, k->pc);
    int left = (ke * 2 <= ki) && (k->pe != k->pg) && (k->pd != k->pg);
    int up = (ke >= ki * 2) && (k->pe != k->pc) && (k->pb != k->pc);

    if (factor == 2) {
        uint32_t *e3 = &n[slot[3]], *e2 = &n[slot[2]], *e1 = &n[slot[1]];
        if (strong) {
            if (left && up) { *e3 = blend_w(*e3, px, 224); *e2 = blend_w(*e2, px, 64); *e1 = blend_w(*e1, px, 64); }
            else if (left) { *e3 = blend_w(*e3, px, 192); *e2 = blend_w(*e2, px, 64); }
            else if (up) { *e3 = blend_w(*e3, px, 192); *e1 = blend_w(*e1, px, 64); }
            else { *e3 = blend_w(*e3, px, 224); }
        } else {
            *e3 = blend_w(*e3, px, 128);
        }
        return;
    }

    if (factor == 3) {
        uint32_t *e8 = &n[slot[8]], *e7 = &n[slot[7]], *e5 = &n[slot[5]],
                 *e6 = &n[slot[6]], *e2 = &n[slot[2]];
        if (strong) {
            if (left && up) {
                *e7 = blend_w(*e7, px, 192); *e5 = blend_w(*e5, px, 192);
                *e8 = px; *e6 = blend_w(*e6, px, 64); *e2 = blend_w(*e2, px, 64);
            } else if (left) {
                *e7 = blend_w(*e7, px, 192); *e5 = blend_w(*e5, px, 64); *e8 = px;
                *e6 = blend_w(*e6, px, 64);
            } else if (up) {
                *e5 = blend_w(*e5, px, 192); *e7 = blend_w(*e7, px, 64); *e8 = px;
                *e2 = blend_w(*e2, px, 64);
            } else {
                *e8 = px; *e7 = blend_w(*e7, px, 128); *e5 = blend_w(*e5, px, 128);
            }
        } else {
            *e8 = blend_w(*e8, px, 128); *e7 = blend_w(*e7, px, 64); *e5 = blend_w(*e5, px, 64);
        }
        return;
    }

    uint32_t *e15 = &n[slot[15]], *e14 = &n[slot[14]], *e11 = &n[slot[11]],
             *e10 = &n[slot[10]], *e13 = &n[slot[13]], *e7 = &n[slot[7]],
             *e12 = &n[slot[12]], *e3 = &n[slot[3]];
    if (strong) {
        if (left && up) {
            *e15 = px; *e14 = blend_w(*e14, px, 192); *e11 = blend_w(*e11, px, 192);
            *e10 = blend_w(*e10, px, 128); *e13 = blend_w(*e13, px, 128);
            *e12 = blend_w(*e12, px, 64); *e3 = blend_w(*e3, px, 64);
        } else if (left) {
            *e15 = px; *e14 = blend_w(*e14, px, 192); *e11 = blend_w(*e11, px, 128);
            *e13 = blend_w(*e13, px, 192); *e10 = blend_w(*e10, px, 64);
            *e12 = blend_w(*e12, px, 128);
        } else if (up) {
            *e15 = px; *e11 = blend_w(*e11, px, 192); *e14 = blend_w(*e14, px, 128);
            *e7 = blend_w(*e7, px, 192); *e10 = blend_w(*e10, px, 64);
            *e3 = blend_w(*e3, px, 128);
        } else {
            *e15 = px; *e14 = blend_w(*e14, px, 192); *e11 = blend_w(*e11, px, 192);
            *e10 = blend_w(*e10, px, 64);
        }
    } else {
        *e15 = blend_w(*e15, px, 128); *e14 = blend_w(*e14, px, 64);
        *e11 = blend_w(*e11, px, 64);
    }
}

static const int XBR2_ROT[4][4] = {
    {0, 1, 2, 3}, {2, 0, 3, 1}, {3, 2, 1, 0}, {1, 3, 0, 2}
};
static const int XBR3_ROT[4][9] = {
    {0, 1, 2, 3, 4, 5, 6, 7, 8},
    {6, 3, 0, 7, 4, 1, 8, 5, 2},
    {8, 7, 6, 5, 4, 3, 2, 1, 0},
    {2, 5, 8, 1, 4, 7, 0, 3, 6}
};
static const int XBR4_ROT[4][16] = {
    {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15},
    {12, 8, 4, 0, 13, 9, 5, 1, 14, 10, 6, 2, 15, 11, 7, 3},
    {15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0},
    {3, 7, 11, 15, 2, 6, 10, 14, 1, 5, 9, 13, 0, 4, 8, 12}
};

static void xbr_generic(const uint32_t *src, int w, int h, uint32_t *dst, int pitch, int factor)
{
    int cells = factor * factor;
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            uint32_t a1 = px_at(src, w, h, x - 1, y - 2), b1 = px_at(src, w, h, x, y - 2),
                     c1 = px_at(src, w, h, x + 1, y - 2);
            uint32_t a0 = px_at(src, w, h, x - 2, y - 1), pa = px_at(src, w, h, x - 1, y - 1),
                     pb = px_at(src, w, h, x, y - 1), pc = px_at(src, w, h, x + 1, y - 1),
                     c4 = px_at(src, w, h, x + 2, y - 1);
            uint32_t d0 = px_at(src, w, h, x - 2, y), pd = px_at(src, w, h, x - 1, y),
                     pe = px_at(src, w, h, x, y), pf = px_at(src, w, h, x + 1, y),
                     f4 = px_at(src, w, h, x + 2, y);
            uint32_t g0 = px_at(src, w, h, x - 2, y + 1), pg = px_at(src, w, h, x - 1, y + 1),
                     ph = px_at(src, w, h, x, y + 1), pi = px_at(src, w, h, x + 1, y + 1),
                     i4 = px_at(src, w, h, x + 2, y + 1);
            uint32_t g5 = px_at(src, w, h, x - 1, y + 2), h5 = px_at(src, w, h, x, y + 2),
                     i5 = px_at(src, w, h, x + 1, y + 2);

            uint32_t cell[16];
            for (int k = 0; k < cells; k++) cell[k] = pe;

            XbrKernel kernels[4] = {
                {pe, pi, ph, pf, pg, pc, pd, pb, f4, i4, h5, i5},
                {pe, pc, pf, pb, pi, pa, ph, pd, b1, c1, f4, c4},
                {pe, pa, pb, pd, pc, pg, pf, ph, d0, a0, b1, a1},
                {pe, pg, pd, ph, pa, pi, pb, pf, h5, g5, d0, g0}
            };
            for (int r = 0; r < 4; r++) {
                const int *slot = factor == 2 ? XBR2_ROT[r]
                                : factor == 3 ? XBR3_ROT[r] : XBR4_ROT[r];
                xbr_kernel(&kernels[r], cell, slot, factor);
            }
            for (int oy = 0; oy < factor; oy++) {
                uint32_t *row = dst + (size_t)(y * factor + oy) * pitch + (size_t)x * factor;
                for (int ox = 0; ox < factor; ox++) row[ox] = cell[oy * factor + ox];
            }
        }
    }
}

static void xbr2x(const uint32_t *s, int w, int h, uint32_t *d, int p) { xbr_generic(s, w, h, d, p, 2); }
static void xbr3x(const uint32_t *s, int w, int h, uint32_t *d, int p) { xbr_generic(s, w, h, d, p, 3); }
static void xbr4x(const uint32_t *s, int w, int h, uint32_t *d, int p) { xbr_generic(s, w, h, d, p, 4); }

}  // namespace

const Scaler kScalers[] = {
    {"Nearest 1x", 1, nearest},
    {"Scale2x", 2, scale2x},
    {"Scale3x", 3, scale3x},
    {"Eagle 2x", 2, eagle2x},
    {"2xSaI", 2, sai2x},
    {"Super2xSaI", 2, super2xsai},
    {"SuperEagle", 2, supereagle},
    {"xBR 2x", 2, xbr2x},
    {"xBR 3x", 3, xbr3x},
    {"xBR 4x", 4, xbr4x},
};

const int kScalerCount = static_cast<int>(sizeof(kScalers) / sizeof(kScalers[0]));

}  // namespace lw
