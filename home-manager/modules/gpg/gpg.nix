{ lib, pkgs, ... }:
{
  programs.gpg = {
    enable = true;
    settings = {
      # https://github.com/drduh/YubiKey-Guide/blob/main/config/gpg.conf
      # https://www.gnupg.org/documentation/manuals/gnupg/GPG-Options.html
      # https://www.gnupg.org/documentation/manuals/gnupg/Option-Index.html
      # View capabilities with 'gpg --version'

      # Use AES256, 192, or 128 as cipher
      personal-cipher-preferences = "AES256 AES192 AES";

      # Use SHA512, 384, or 256 as digest
      personal-digest-preferences = "SHA512 SHA384 SHA256";

      # Use ZLIB, BZIP2, ZIP, or no compression
      personal-compress-preferences = "ZLIB BZIP2 ZIP Uncompressed";

      # Default preferences for new keys
      default-preference-list = "SHA512 SHA384 SHA256 AES256 AES192 AES ZLIB BZIP2 ZIP Uncompressed";

      # SHA512 as digest to sign keys
      cert-digest-algo = "SHA512";

      # SHA512 as digest for symmetric ops
      s2k-digest-algo = "SHA512";

      # AES256 as cipher for symmetric ops
      s2k-cipher-algo = "AES256";

      # UTF-8 support for compatibility
      charset = "utf-8";
      # Suppress Home Manager's additional display-charset default.
      display-charset = false;

      # No comments in messages
      no-comments = true;

      # No version in output
      no-emit-version = true;

      # Disable banner
      no-greeting = true;

      # Long key id format
      keyid-format = "0xlong";

      # Display UID validity
      list-options = "show-uid-validity";
      verify-options = "show-uid-validity";

      # Display all keys and their fingerprints
      with-fingerprint = true;

      # Display key origins and updates
      # with-key-origin = true;

      # Cross-certify subkeys are present and valid
      require-cross-certification = true;

      # Enforce memory locking to avoid accidentally swapping GPG memory to disk
      require-secmem = true;

      # Disable caching of passphrase for symmetrical ops
      no-symkey-cache = true;

      # Output ASCII instead of binary
      armor = true;

      # Enable smartcard
      use-agent = true;

      # Disable recipient key ID in messages (WARNING: breaks Mailvelope)
      throw-keyids = true;

      # Default key ID to use (helpful with throw-keyids)
      # default-key = "0xFF00000000000001";
      # trusted-key = "0xFF00000000000001";

      # Group recipient keys (preferred ID last)
      # group = "keygroup = 0xFF00000000000003 0xFF00000000000002 0xFF00000000000001";

      # Proxy settings for keyserver connections
      # keyserver-options = "http-proxy=http://127.0.0.1:8118";
      # keyserver-options = "http-proxy=socks5-hostname://127.0.0.1:9050";

      # Enable key retrieval using WKD and DANE
      # auto-key-locate = "wkd,dane,local";
      # auto-key-retrieve = true;

      # Trust delegation mechanism
      # trust-model = "tofu+pgp";

      # Replace list-options above to also show expired subkeys
      # list-options = [ "show-uid-validity" "show-unusable-subkeys" ];

      # Verbose output
      # verbose = true;
    };
    scdaemonSettings = {
      disable-ccid = true;
    };
  };

  services.gpg-agent = {
    enable = true;
    pinentry = {
      package = pkgs.pinentry-all;
      program = "pinentry-gnome3";
    };
    sshKeys = [ "89BF9B1DE72B3EECA77B7FF7F065059FAA174B16" ];
    enableZshIntegration = true;
    enableSshSupport = true;
    enableExtraSocket = true;
  };
}
