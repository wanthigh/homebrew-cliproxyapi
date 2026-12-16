class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.28"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.28/CLIProxyAPI_8.1.28_darwin_amd64.tar.gz"
      sha256 "00c6a4de48f161c746e3bea4ae70f7f7af93627aa1762c606b5c47b756076303"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.28/CLIProxyAPI_8.1.28_darwin_aarch64.tar.gz"
      sha256 "e49c57565287d3a3c0df80245a75157a84d79dc727e081b0d13468fb75b18a44"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.28/CLIProxyAPI_8.1.28_linux_amd64.tar.gz"
      sha256 "529cb737cb470f11e038ce58492cd8ec3ab6888b6e9724622e4e5c4797a6f060"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.28/CLIProxyAPI_8.1.28_linux_aarch64.tar.gz"
      sha256 "cf528fe9d92a28deb75d30151b0770d774251c33562bf690e53cf47d09992639"
    end
  end

  def install
    bin.install "cli-proxy-api" => "cliproxyapi"
  end

  def post_install
    (etc/"cliproxyapi.conf.default").write <<~EOS
      # CLIProxyAPI Configuration File
      # Edit this file to configure cliproxyapi
    EOS
  end

  service do
    run [opt_bin/"cliproxyapi", "-config", etc/"cliproxyapi.conf"]
    keep_alive true
  end

  test do
    assert_match "CLIProxyAPI Version: 8.1.28", shell_output("#{bin}/cliproxyapi version")
  end
end
