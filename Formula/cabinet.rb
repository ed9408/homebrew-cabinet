class Cabinet < Formula
  desc "Genera proyectos frontend, backend o fullstack a partir de una arquitectura"
  homepage "https://github.com/ed9408/cabinet"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.4.0/cabinet-darwin-arm64"
      sha256 "8f61ea7093d9fa73e0896bd69cb6cfae2f817344e1cd2cc3411bf201d6ce04a4"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.4.0/cabinet-darwin-x64"
      sha256 "0823efbadf5ce979d5b4b4fbecf6ccad7cf1ffd32b278e34045eefc7c48fdbc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.4.0/cabinet-linux-arm64"
      sha256 "edfe7091a4927034554cd6265aea8efc86126ee9fd85a7c417ca6de54358bceb"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.4.0/cabinet-linux-x64"
      sha256 "3f73295fbf93a688ddf9f36dd183a9ff07d82865907578955e75aacba5fc56a4"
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
