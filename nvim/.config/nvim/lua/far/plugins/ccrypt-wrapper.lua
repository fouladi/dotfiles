-- ccrypt-wrapper.nvim: encrypt/decrypt buffers and files with `ccrypt`
-- (AES/Rijndael, 256-bit). The plugin only defines user commands, so it is
-- loaded the first time one of them is used.
--   :Encrypt / :Decrypt          - encrypt/decrypt the buffer content in place
--   :EncryptFile / :DecryptFile  - encrypt/decrypt the whole file (<file>.cpt)
--   :Keychange                   - Changes the password of the encrypted buffer
--   :KeychangeFile               - Changes the password of the whole encrypted file
--   :Unixcrypt                   - decrypt buffer content encrypted with the old Unix crypt(1) tool
return {
    "fouladi/ccrypt-wrapper.nvim",
    cmd = { "Encrypt", "Decrypt", "EncryptFile", "DecryptFile", "Keychange", "KeychangeFile", "Unixcrypt" },
    opts = {},
}
