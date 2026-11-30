package com.sremonak.pixelcraft.core.common;

import org.junit.Test;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

public class CoreMathAndLutTest {

    @Test
    public void testSplineCurveIdentityAndMonotonicity() {
        List<float[]> identity = new ArrayList<>();
        identity.add(new float[]{0f, 0f});
        identity.add(new float[]{1f, 1f});
        assertTrue(SplineCurve.isIdentity(identity));

        int[] idLut = SplineCurve.buildLut256(identity);
        assertEquals(0, idLut[0]);
        assertEquals(255, idLut[255]);
        assertEquals(128, idLut[128], 1);

        // S-curve contrast points
        List<float[]> sCurve = new ArrayList<>();
        sCurve.add(new float[]{0f, 0f});
        sCurve.add(new float[]{0.25f, 0.15f});
        sCurve.add(new float[]{0.75f, 0.85f});
        sCurve.add(new float[]{1f, 1f});
        assertFalse(SplineCurve.isIdentity(sCurve));

        int[] lut = SplineCurve.buildLut256(sCurve);
        for (int i = 1; i < 256; i++) {
            assertTrue("Monotone cubic spline must not reverse slope", lut[i] >= lut[i - 1]);
        }
        assertTrue(lut[64] < 64);
        assertTrue(lut[192] > 192);
    }

    @Test
    public void testCubeLutParserAndTrilinearInterpolation() throws IOException {
        String cube = "TITLE \"UnitTest2x2x2\"\n"
                + "LUT_3D_SIZE 2\n"
                + "DOMAIN_MIN 0.0 0.0 0.0\n"
                + "DOMAIN_MAX 1.0 1.0 1.0\n"
                + "0.0 0.0 0.0\n"
                + "1.0 0.0 0.0\n"
                + "0.0 1.0 0.0\n"
                + "1.0 1.0 0.0\n"
                + "0.0 0.0 1.0\n"
                + "1.0 0.0 1.0\n"
                + "0.0 1.0 1.0\n"
                + "1.0 1.0 1.0\n";

        CubeLut lut = CubeLut.parse(cube);
        assertEquals(2, lut.size);

        float[] out = new float[3];
        lut.sampleTrilinear(0.35f, 0.65f, 0.80f, out);
        assertEquals(0.35f, out[0], 0.001f);
        assertEquals(0.65f, out[1], 0.001f);
        assertEquals(0.80f, out[2], 0.001f);

        for (int preset = 1; preset <= 7; preset++) {
            CubeLut builtIn = CubeLut.createBuiltInPreset(preset);
            assertNotNull(builtIn);
            assertEquals(17, builtIn.size);
        }
    }

    @Test
    public void testFastBlurEnergyPreservationAndSpread() {
        int w = 16, h = 16;
        int[] uniform = new int[w * h];
        for (int i = 0; i < uniform.length; i++) uniform[i] = 0xFF4080C0;
        FastBlur.stackBoxBlur(uniform, w, h, 3);
        assertEquals(0xFF4080C0, uniform[(h / 2) * w + (w / 2)]);

        int[] impulse = new int[w * h];
        for (int i = 0; i < impulse.length; i++) impulse[i] = 0xFF000000;
        impulse[8 * w + 8] = 0xFFFFFFFF;
        FastBlur.stackBoxBlur(impulse, w, h, 2);
        int centerR = (impulse[8 * w + 8] >> 16) & 0xFF;
        int neighborR = (impulse[8 * w + 9] >> 16) & 0xFF;
        assertTrue(centerR > 0 && centerR < 255);
        assertTrue(neighborR > 0);
    }

    @Test
    public void testCancelTokenAndSubsamplingMath() {
        CancelToken token = new CancelToken();
        assertFalse(token.isCancelled());
        token.cancel();
        assertTrue(token.isCancelled());

        int sample = MemoryBudget.calculateInSampleSize(8000, 6000, 1024, 1024);
        assertTrue(sample >= 4);
        assertEquals(0, sample & (sample - 1)); // Power of two
    }
}
