package com.workconnect.util;

import java.security.SecureRandom;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class PasswordUtil {

    private static byte[] derive(
            String password, byte[] salt) {

        PBEKeySpec spec = new PBEKeySpec(
                password.toCharArray(),
                salt, 600000, 256);

        try {

            return SecretKeyFactory
                .getInstance("PBKDF2WithHmacSHA256")
                .generateSecret(spec)
                .getEncoded();

        } catch (GeneralSecurityException e) {

            throw new IllegalStateException(e);

        } finally {

            spec.clearPassword();
        }
    }

    public static String hash(String password) {

        byte[] salt = new byte[16];

        new SecureRandom().nextBytes(salt);

        byte[] hashedPassword = derive(password, salt);

        return Base64.getEncoder().encodeToString(salt)
                + ":" +
                Base64.getEncoder()
                      .encodeToString(hashedPassword);
    }

    public static boolean verify(
            String password, String stored) {

        if (stored == null) return false;

        try {

            String[] parts = stored.split(":");

            if (parts.length != 2) return false;

            byte[] salt = Base64.getDecoder()
                                .decode(parts[0]);

            byte[] expected = Base64.getDecoder()
                                    .decode(parts[1]);

            return MessageDigest.isEqual(
                    expected, derive(password, salt));

        } catch (IllegalArgumentException e) {

            return false;
        }
    }
}

