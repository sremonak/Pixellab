package com.sremonak.pixelcraft.core.common;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.List;

/**
 * Adobe .cube 3D LUT parser, trilinear interpolator, and built-in studio cinematic LUT generator.
 */
public final class CubeLut {

    public static final String[] BUILTIN_LUT_NAMES = new String[]{
            "None (Original)",
            "Teal & Orange Cinema",
            "Warm Golden Hour",
            "Fuji Emerald Film",
            "Bleach Bypass",
            "Classic Silver Noir",
            "Cyber Magenta Dusk",
            "Crisp Matte Editorial"
    };

    public final int size;
    public final float[] table; // length = size * size * size * 3 (R fastest, then G, then B per .cube spec)
    public final float[] domainMin = new float[]{0f, 0f, 0f};
    public final float[] domainMax = new float[]{1f, 1f, 1f};

    public CubeLut(int size, float[] table) {
        this.size = size;
        this.table = table;
    }

    public static CubeLut parseCubeStream(String titleHint, java.io.InputStream in) throws IOException {
        return parse(new java.io.InputStreamReader(in, java.nio.charset.StandardCharsets.UTF_8));
    }

    public void sampleTrilinear(float r, float g, float b, float[] outRgb) {
        lookup(r, g, b, 1.0f, outRgb);
    }

    public static CubeLut parse(String cubeContent) throws IOException {
        return parse(new StringReader(cubeContent));
    }

    public static CubeLut parse(Reader reader) throws IOException {
        BufferedReader br = new BufferedReader(reader);
        int lutSize = -1;
        float[] dMin = new float[]{0f, 0f, 0f};
        float[] dMax = new float[]{1f, 1f, 1f};
        List<float[]> rows = new ArrayList<>();

        String line;
        while ((line = br.readLine()) != null) {
            line = line.trim();
            if (line.isEmpty() || line.startsWith("#") || line.startsWith("TITLE")) {
                continue;
            }
            if (line.startsWith("LUT_3D_SIZE")) {
                String[] parts = line.split("\\s+");
                if (parts.length >= 2) {
                    lutSize = Integer.parseInt(parts[1]);
                    if (lutSize < 2 || lutSize > 65) {
                        throw new IOException("Unsupported LUT_3D_SIZE: " + lutSize);
                    }
                }
                continue;
            }
            if (line.startsWith("LUT_1D_SIZE")) {
                throw new IOException("1D LUT not supported; expected 3D .cube LUT");
            }
            if (line.startsWith("DOMAIN_MIN")) {
                String[] p = line.split("\\s+");
                if (p.length >= 4) {
                    dMin[0] = Float.parseFloat(p[1]);
                    dMin[1] = Float.parseFloat(p[2]);
                    dMin[2] = Float.parseFloat(p[3]);
                }
                continue;
            }
            if (line.startsWith("DOMAIN_MAX")) {
                String[] p = line.split("\\s+");
                if (p.length >= 4) {
                    dMax[0] = Float.parseFloat(p[1]);
                    dMax[1] = Float.parseFloat(p[2]);
                    dMax[2] = Float.parseFloat(p[3]);
                }
                continue;
            }
            char c0 = line.charAt(0);
            if ((c0 >= '0' && c0 <= '9') || c0 == '-' || c0 == '+' || c0 == '.') {
                String[] p = line.split("\\s+");
                if (p.length >= 3) {
                    rows.add(new float[]{
                            Float.parseFloat(p[0]),
                            Float.parseFloat(p[1]),
                            Float.parseFloat(p[2])
                    });
                }
            }
        }

        if (lutSize < 2) {
            throw new IOException("Missing LUT_3D_SIZE header");
        }
        int expected = lutSize * lutSize * lutSize;
        if (rows.size() < expected) {
            throw new IOException("Incomplete .cube data: got " + rows.size() + ", expected " + expected);
        }

        float[] flat = new float[expected * 3];
        for (int i = 0; i < expected; i++) {
            float[] rgb = rows.get(i);
            flat[i * 3] = rgb[0];
            flat[i * 3 + 1] = rgb[1];
            flat[i * 3 + 2] = rgb[2];
        }
        CubeLut lut = new CubeLut(lutSize, flat);
        System.arraycopy(dMin, 0, lut.domainMin, 0, 3);
        System.arraycopy(dMax, 0, lut.domainMax, 0, 3);
        return lut;
    }

    /**
     * Trilinear interpolation in 3D LUT grid with intensity blend [0..1].
     */
    public void lookup(float r, float g, float b, float intensity, float[] outRgb) {
        float nr = clamp01((r - domainMin[0]) / Math.max(1e-5f, domainMax[0] - domainMin[0]));
        float ng = clamp01((g - domainMin[1]) / Math.max(1e-5f, domainMax[1] - domainMin[1]));
        float nb = clamp01((b - domainMin[2]) / Math.max(1e-5f, domainMax[2] - domainMin[2]));

        int maxIdx = size - 1;
        float fr = nr * maxIdx;
        float fg = ng * maxIdx;
        float fb = nb * maxIdx;

        int r0 = Math.min(maxIdx, (int) fr);
        int g0 = Math.min(maxIdx, (int) fg);
        int b0 = Math.min(maxIdx, (int) fb);
        int r1 = Math.min(maxIdx, r0 + 1);
        int g1 = Math.min(maxIdx, g0 + 1);
        int b1 = Math.min(maxIdx, b0 + 1);

        float dr = fr - r0;
        float dg = fg - g0;
        float db = fb - b0;

        int s = size;
        int s2 = size * size;

        int i000 = (b0 * s2 + g0 * s + r0) * 3;
        int i100 = (b0 * s2 + g0 * s + r1) * 3;
        int i010 = (b0 * s2 + g1 * s + r0) * 3;
        int i110 = (b0 * s2 + g1 * s + r1) * 3;
        int i001 = (b1 * s2 + g0 * s + r0) * 3;
        int i101 = (b1 * s2 + g0 * s + r1) * 3;
        int i011 = (b1 * s2 + g1 * s + r0) * 3;
        int i111 = (b1 * s2 + g1 * s + r1) * 3;

        for (int ch = 0; ch < 3; ch++) {
            float c00 = table[i000 + ch] * (1f - dr) + table[i100 + ch] * dr;
            float c10 = table[i010 + ch] * (1f - dr) + table[i110 + ch] * dr;
            float c01 = table[i001 + ch] * (1f - dr) + table[i101 + ch] * dr;
            float c11 = table[i011 + ch] * (1f - dr) + table[i111 + ch] * dr;

            float c0 = c00 * (1f - dg) + c10 * dg;
            float c1 = c01 * (1f - dg) + c11 * dg;
            float sampled = c0 * (1f - db) + c1 * db;

            float orig = (ch == 0) ? r : (ch == 1 ? g : b);
            outRgb[ch] = clamp01(orig + (sampled - orig) * intensity);
        }
    }

    public static CubeLut createBuiltInPreset(int presetIndex) {
        if (presetIndex <= 0) return null;
        final int n = 17;
        float[] flat = new float[n * n * n * 3];
        int idx = 0;
        for (int bi = 0; bi < n; bi++) {
            float b = bi / (float) (n - 1);
            for (int gi = 0; gi < n; gi++) {
                float g = gi / (float) (n - 1);
                for (int ri = 0; ri < n; ri++) {
                    float r = ri / (float) (n - 1);
                    float luma = 0.2126f * r + 0.7152f * g + 0.0722f * b;
                    float or = r, og = g, ob = b;

                    switch (presetIndex) {
                        case 1: { // Teal & Orange Cinema
                            float shadowWeight = 1f - luma;
                            float hiWeight = luma;
                            or = clamp01(r + hiWeight * 0.10f - shadowWeight * 0.06f);
                            og = clamp01(g + hiWeight * 0.02f + shadowWeight * 0.03f);
                            ob = clamp01(b - hiWeight * 0.09f + shadowWeight * 0.11f);
                            break;
                        }
                        case 2: { // Warm Golden Hour
                            or = clamp01(r * 1.09f + 0.02f);
                            og = clamp01(g * 1.03f + 0.01f);
                            ob = clamp01(b * 0.88f);
                            break;
                        }
                        case 3: { // Fuji Emerald Film
                            or = clamp01(0.03f + r * 0.94f);
                            og = clamp01(0.04f + g * 1.02f);
                            ob = clamp01(0.04f + b * 0.96f);
                            break;
                        }
                        case 4: { // Bleach Bypass
                            float desatR = r * 0.45f + luma * 0.55f;
                            float desatG = g * 0.45f + luma * 0.55f;
                            float desatB = b * 0.45f + luma * 0.55f;
                            or = clamp01((desatR - 0.5f) * 1.28f + 0.5f);
                            og = clamp01((desatG - 0.5f) * 1.28f + 0.5f);
                            ob = clamp01((desatB - 0.5f) * 1.28f + 0.5f);
                            break;
                        }
                        case 5: { // Classic Silver Noir
                            float sCurve = clamp01((luma - 0.5f) * 1.22f + 0.5f);
                            or = sCurve;
                            og = sCurve;
                            ob = clamp01(sCurve * 1.02f);
                            break;
                        }
                        case 6: { // Cyber Magenta Dusk
                            or = clamp01(r * 1.06f + (1f - luma) * 0.05f);
                            og = clamp01(g * 0.90f);
                            ob = clamp01(b * 1.12f + 0.04f);
                            break;
                        }
                        default: { // Crisp Matte Editorial
                            or = clamp01(0.06f + r * 0.89f);
                            og = clamp01(0.06f + g * 0.89f);
                            ob = clamp01(0.07f + b * 0.88f);
                            break;
                        }
                    }
                    flat[idx++] = or;
                    flat[idx++] = og;
                    flat[idx++] = ob;
                }
            }
        }
        return new CubeLut(n, flat);
    }

    private static float clamp01(float v) {
        return Math.max(0f, Math.min(1f, v));
    }
}
