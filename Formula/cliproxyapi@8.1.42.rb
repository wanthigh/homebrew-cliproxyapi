class CliproxyapiAT8142 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.42"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.42/CLIProxyAPI_8.1.42_darwin_amd64.tar.gz"
      sha256 "324cb7b5c12d0ac1d9d6c2d4c1ec81c4f5461a9a48e1f0b28647be63c569c954"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.42/CLIProxyAPI_8.1.42_darwin_aarch64.tar.gz"
      sha256 "d900780ddf294921385534dbc660f4499ed2939809b97e62fd44ff14db08e060"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.42/CLIProxyAPI_8.1.42_linux_amd64.tar.gz"
      sha256 "013a1f4e4274ec935598c075b63e3a853ca788668db5c96d52fdd59043f11a51"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.42/CLIProxyAPI_8.1.42_linux_aarch64.tar.gz"
      sha256 "01be86f14160e5fcd9898d83f503984f67ef0e7120e4259cbf674245c650cf7a"
    end
  end

  def install
    bin.install "cli-proxy-api" => "cliproxyapi"
  end

  service do
    run [opt_bin/"cliproxyapi", "-config", etc/"cliproxyapi.conf"]
    keep_alive true
  end

  test do
    assert_match "CLIProxyAPI Version: 8.1.42", shell_output("#{bin}/cliproxyapi version")
  end
end
