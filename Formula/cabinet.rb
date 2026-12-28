class Cabinet < Formula
  desc "Genera proyectos frontend, backend o fullstack a partir de una arquitectura"
  homepage "https://github.com/ed9408/cabinet"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.5.0/cabinet-darwin-arm64"
      sha256 "00f73a14338fd85bf88a8c6abc213408d21dec820360476cd3b94e1384f25d4f"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.5.0/cabinet-darwin-x64"
      sha256 "b014368a7bd8e6766900eb73ce202aa2a6bd2cd515f244a1972948ac2d8bb661"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.5.0/cabinet-linux-arm64"
      sha256 "8aed5929a222b3e3391cd1b53354cf2e7e10e66ee60fce11b41b9955eb10c29a"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.5.0/cabinet-linux-x64"
      sha256 "dc843b6133ea043cc46d77164b9b81a709fce438559ee58742a3753cc66d3812"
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
