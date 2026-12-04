package com.infinity.wallpaper;

import android.content.Context;
import android.opengl.GLES20;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * Replaces Samsung's BitmapFactory ASTC decode in TextureHelper.loadTexture: the original .astc
 * resource (byte-identical, 16-byte header + blocks) is handed to the GPU as a compressed texture.
 * Same sampler state as the original (LINEAR/LINEAR, no mipmaps); wrap is CLAMP_TO_EDGE because
 * ES 2.0 requires it for non-power-of-two textures (atlas sizes are NPOT).
 */
public final class AstcTexture {
    private static final String TAG = "InfinityAstc";
    private static final int GL_COMPRESSED_RGBA_ASTC_4x4_KHR = 0x93B0;

    private AstcTexture() {}

    /** @return GL texture name, or 0 on failure (same contract as the original TextureHelper). */
    public static int load(Context context, int resourceId) {
        byte[] data;
        try {
            InputStream in = context.getResources().openRawResource(resourceId);
            try {
                ByteArrayOutputStream bos = new ByteArrayOutputStream(1 << 20);
                byte[] buf = new byte[1 << 16];
                int n;
                while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
                data = bos.toByteArray();
            } finally {
                in.close();
            }
        } catch (Exception e) {
            Log.w(TAG, "cannot read resource " + resourceId, e);
            return 0;
        }
        if (data.length < 16 || (data[0] & 0xff) != 0x13 || (data[1] & 0xff) != 0xAB
                || (data[2] & 0xff) != 0xA1 || (data[3] & 0xff) != 0x5C) {
            Log.w(TAG, "resource " + resourceId + " is not ASTC");
            return 0;
        }
        int bx = data[4] & 0xff, by = data[5] & 0xff;
        int w = (data[7] & 0xff) | ((data[8] & 0xff) << 8) | ((data[9] & 0xff) << 16);
        int h = (data[10] & 0xff) | ((data[11] & 0xff) << 8) | ((data[12] & 0xff) << 16);
        int format = formatFor(bx, by);
        if (format == 0) {
            Log.w(TAG, "unsupported ASTC block " + bx + "x" + by);
            return 0;
        }
        int size = data.length - 16;
        ByteBuffer bb = ByteBuffer.allocateDirect(size).order(ByteOrder.nativeOrder());
        bb.put(data, 16, size).position(0);

        int[] tex = new int[1];
        GLES20.glGenTextures(1, tex, 0);
        if (tex[0] == 0) {
            Log.w(TAG, "glGenTextures failed");
            return 0;
        }
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, tex[0]);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glCompressedTexImage2D(GLES20.GL_TEXTURE_2D, 0, format, w, h, 0, size, bb);
        int err = GLES20.glGetError();
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, 0);
        if (err != GLES20.GL_NO_ERROR) {
            Log.e(TAG, "glCompressedTexImage2D GL error 0x" + Integer.toHexString(err)
                    + " res=" + resourceId + " " + w + "x" + h + " block " + bx + "x" + by);
            GLES20.glDeleteTextures(1, tex, 0);
            return 0;
        }
        Log.d(TAG, "ASTC texture " + tex[0] + " res=" + resourceId + " " + w + "x" + h + " block " + bx + "x" + by);
        return tex[0];
    }

    private static int formatFor(int bx, int by) {
        int[][] blocks = {{4, 4}, {5, 4}, {5, 5}, {6, 5}, {6, 6}, {8, 5}, {8, 6}, {8, 8},
                {10, 5}, {10, 6}, {10, 8}, {10, 10}, {12, 10}, {12, 12}};
        for (int i = 0; i < blocks.length; i++) {
            if (blocks[i][0] == bx && blocks[i][1] == by) return GL_COMPRESSED_RGBA_ASTC_4x4_KHR + i;
        }
        return 0;
    }
}
