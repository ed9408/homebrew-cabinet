class Cabinet < Formula
  desc "Genera proyectos frontend, backend o fullstack a partir de una arquitectura"
  homepage "https://github.com/ed9408/cabinet"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.2.0/cabinet-darwin-arm64"
      sha256 "5b27de1c377953ea2381565f507a254ff92cd090711796364388d817cb151520"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.2.0/cabinet-darwin-x64"
      sha256 "938e59c26908ceec9ba0569f2967e19f2677872714e5d08812a6ee1340ec78c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.2.0/cabinet-linux-arm64"
      sha256 "f45b9630f8600398e1491abcad08a41775aa0c30fb36a485313b2baae2a67aa2"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.2.0/cabinet-linux-x64"
      sha256 "ed1477476f5497288f60ee8bd96a7d8182a57e51cdbd819e47a459fba2958614"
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
