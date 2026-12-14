class CliproxyapiAT8124 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.24"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.24/CLIProxyAPI_8.1.24_darwin_amd64.tar.gz"
      sha256 "d39ba85801327950070480d4731075e99bda4408b39284601f36efa582fa8387"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.24/CLIProxyAPI_8.1.24_darwin_aarch64.tar.gz"
      sha256 "e8074bc69cb39540b8d7a1084a3fd62e2f08f3360b1f62d1d5d07fc49a147996"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.24/CLIProxyAPI_8.1.24_linux_amd64.tar.gz"
      sha256 "6d0880bb50a93fd58470a9459b61036835a64f674f6598c5bf0f09b368058e25"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.24/CLIProxyAPI_8.1.24_linux_aarch64.tar.gz"
      sha256 "b748c01c50bd4266b6ab2b5904337a5696992698581b3f228c630e080191550a"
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
    assert_match "CLIProxyAPI Version: 8.1.24", shell_output("#{bin}/cliproxyapi version")
  end
end
