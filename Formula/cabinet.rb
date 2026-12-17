class Cabinet < Formula
  desc "Genera proyectos frontend, backend o fullstack a partir de una arquitectura"
  homepage "https://github.com/ed9408/cabinet"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.3.0/cabinet-darwin-arm64"
      sha256 "243f80ede3fd146cfc04c3890e58a10544842fe189827a0897537d57ebeb00da"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.3.0/cabinet-darwin-x64"
      sha256 "ba90bb2e02b88203434cc787c2a791c18de066fe1e2b94027ca8d3bac693c95c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.3.0/cabinet-linux-arm64"
      sha256 "76ef399a09325ad494e16873e4282f9ade696159932752850db04643f333d0b3"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.3.0/cabinet-linux-x64"
      sha256 "06132f36487be8b80a7b3929527ba99b2860b708a1aa7e3304f36d9ba1b7534d"
    end
  end

  def install
    bin.install Dir["cabinet-*"].first => "cabinet"
    # El binario se descarga sin permiso de ejecución y Homebrew solo corrige los permisos al terminar
    # la instalación; hay que darlo aquí porque la línea siguiente lo ejecuta.
    (bin/"cabinet").chmod 0755
    # Ejecuta `cabinet completion <shell>` e instala cada script donde Homebrew lo carga automáticamente.
    generate_completions_from_executable(bin/"cabinet", "completion", shells: [:bash, :zsh, :fish, :pwsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cabinet --version")
    assert_match "compdef _cabinet cabinet", shell_output("#{bin}/cabinet completion zsh")
  end
end
