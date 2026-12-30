{
  description = "TeX Live for the English and Russian résumés";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }: {
    packages = builtins.mapAttrs (_: pkgs: {
      default = pkgs.texliveBasic.withPackages (ps: with ps; [
        latex latex-bin amsmath graphics adjustbox
        babel-english babel-russian hyphen-russian cyrillic lh cm-super ec
        geometry enumitem xcolor hyperref titlesec
      ]);
    }) nixpkgs.legacyPackages;

    apps = builtins.mapAttrs (system: pkgs: {
      default = {
        type = "app";
        meta.description = "Rebuild both résumé PDFs in public/static";
        program = pkgs.lib.getExe (pkgs.writeShellApplication {
          name = "build-resumes";
          runtimeInputs = [ self.packages.${system}.default pkgs.coreutils ];
          text = ''
            cd public/static
            build=$(mktemp -d)
            trap 'rm -rf "$build"' EXIT

            export SOURCE_DATE_EPOCH=1 FORCE_SOURCE_DATE=1 TZ=UTC
            for name in resume resume-en; do
              for _ in 1 2; do
                pdflatex -halt-on-error -interaction=nonstopmode \
                  -output-directory="$build" -jobname="$name" \
                  "\\pdfinfoomitdate=1\\pdftrailerid{}\\input{$name.tex}"
              done
            done

            cp "$build/resume.pdf" "$build/resume-en.pdf" .
          '';
        });
      };
    }) nixpkgs.legacyPackages;
  };
}
