{ pkgs }:
    pkgs.stdenvNoCC.mkDerivation {
        pname = "yamis-icons";
        version = "unstable";

        src = pkgs.fetchFromBitbucket {
            owner = "dirn-typo";
            repo = "yet-another-monochrome-icon-set";
            rev = "main";
            hash = "sha256-jy6pNf1oygrlwH5zWXIE1qcINSCeOHXStMZCv1BCMho=";
        };

        installPhase = ''
            mkdir -p $out/share/icons/YAMIS
            cp -r . $out/share/icons/YAMIS
        '';
}
