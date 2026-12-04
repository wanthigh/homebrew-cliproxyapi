class CliproxyapiAT8114 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.14"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.14/CLIProxyAPI_8.1.14_darwin_amd64.tar.gz"
      sha256 "3edb28dcbd4a08f126d3f73a910ffa689ba9e91224ed0d76ceee7988f8762391"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.14/CLIProxyAPI_8.1.14_darwin_aarch64.tar.gz"
      sha256 "f7fc2bd57ce0e7f7b73712eecd16185fab0361c3c8708a202ad26016004c2f0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.14/CLIProxyAPI_8.1.14_linux_amd64.tar.gz"
      sha256 "6382a2064ba35678fedb501512f82f553adcaa8c02cafbd57c52cfcdd847d9f6"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.14/CLIProxyAPI_8.1.14_linux_aarch64.tar.gz"
      sha256 "3f601ef3aca32084075572ed590cc16b967aad1bf4918d29fdc9740379545baa"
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
    assert_match "CLIProxyAPI Version: 8.1.14", shell_output("#{bin}/cliproxyapi version")
  end
end
