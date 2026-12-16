class CliproxyapiAT8127 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.27"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.27/CLIProxyAPI_8.1.27_darwin_amd64.tar.gz"
      sha256 "53ee6c815cd6795a9a2e7e9ed1259e711362629a406cfb7e7fc05bd2fd8aacf8"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.27/CLIProxyAPI_8.1.27_darwin_aarch64.tar.gz"
      sha256 "04b2f0fba8ee619fb6b4cd23322c590f2396328282697a599d7a55eb3b21874d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.27/CLIProxyAPI_8.1.27_linux_amd64.tar.gz"
      sha256 "ea650c0354225ad82502e95175d5c78eb03cb5ab50136b196b06cbaa3ee5a549"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.27/CLIProxyAPI_8.1.27_linux_aarch64.tar.gz"
      sha256 "95752c449c7dc7d7c25ffd32ec1930e6e693b906db568c04920ab6134edc56d9"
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
    assert_match "CLIProxyAPI Version: 8.1.27", shell_output("#{bin}/cliproxyapi version")
  end
end
