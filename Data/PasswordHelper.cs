using System;
using System.Security.Cryptography;

namespace factorymanagment.Data
{
    /// <summary>
    /// PBKDF2 password hashing and verification helper.
    /// </summary>
    public static class PasswordHelper
    {
        private const int SaltSize = 16;
        private const int KeySize = 32;
        private const int Iterations = 10000;

        public static string HashPassword(string password)
        {
            using (var rng = new RNGCryptoServiceProvider())
            {
                byte[] salt = new byte[SaltSize];
                rng.GetBytes(salt);

                using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations))
                {
                    byte[] key = pbkdf2.GetBytes(KeySize);
                    return Convert.ToBase64String(salt) + ":" + Convert.ToBase64String(key);
                }
            }
        }

        public static bool VerifyPassword(string password, string storedHash)
        {
            if (string.IsNullOrEmpty(storedHash))
                return false;

            string[] parts = storedHash.Split(':');
            if (parts.Length != 2)
                return false;

            byte[] salt = Convert.FromBase64String(parts[0]);
            byte[] expectedKey = Convert.FromBase64String(parts[1]);

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations))
            {
                byte[] actualKey = pbkdf2.GetBytes(KeySize);
                if (actualKey.Length != expectedKey.Length)
                    return false;

                int diff = 0;
                for (int i = 0; i < actualKey.Length; i++)
                    diff |= actualKey[i] ^ expectedKey[i];

                return diff == 0;
            }
        }
    }
}
