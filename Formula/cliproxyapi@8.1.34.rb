class CliproxyapiAT8134 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.34"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.34/CLIProxyAPI_8.1.34_darwin_amd64.tar.gz"
      sha256 "b526f345caee70f03081e887053b475399b061392dd6660e47285142c6595745"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.34/CLIProxyAPI_8.1.34_darwin_aarch64.tar.gz"
      sha256 "f4d549f0443ec07fe7b3df397796cd0343c367fa781429820d293efaa318fdeb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.34/CLIProxyAPI_8.1.34_linux_amd64.tar.gz"
      sha256 "729bd2952be3d001892902663ef1116a64a2c75f6a5ac45f9ea6c1adc0b2c704"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.34/CLIProxyAPI_8.1.34_linux_aarch64.tar.gz"
      sha256 "efdd43386bae77179ea0c631c791c52be91461f86b65007830a58f0d10f85420"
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
    assert_match "CLIProxyAPI Version: 8.1.34", shell_output("#{bin}/cliproxyapi version")
  end
end
