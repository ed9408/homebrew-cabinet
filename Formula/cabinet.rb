class Cabinet < Formula
  desc "Genera proyectos frontend, backend o fullstack a partir de una arquitectura"
  homepage "https://github.com/ed9408/cabinet"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.1.0/cabinet-darwin-arm64"
      sha256 "20c90ee258ccd4fa18e9c63235f97ec8a03ca14b5590b8847193cc22906d5250"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.1.0/cabinet-darwin-x64"
      sha256 "3fca2cc27cd2bd16d0afcaf0566adb5a31b465bc6406239ff6a3097e23e40bdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ed9408/cabinet/releases/download/v0.1.0/cabinet-linux-arm64"
      sha256 "4d403f78e37e486e1be34f4352684d4020ead7f8b086f312abbda50e57c75d68"
    end
    on_intel do
      url "https://github.com/ed9408/cabinet/releases/download/v0.1.0/cabinet-linux-x64"
      sha256 "c52f5b358ba2ccd63c966793e69041cd1078343a306daf9646b0bc3d5740c67a"
    end
  end

  def install
    bin.install Dir["cabinet-*"].first => "cabinet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cabinet --version")
  end
end
