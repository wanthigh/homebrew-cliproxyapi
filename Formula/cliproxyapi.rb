class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.31"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.31/CLIProxyAPI_8.1.31_darwin_amd64.tar.gz"
      sha256 "a214d3cab24aeb27c53f745a4a9006f56592600eafee5289ac253803274194a4"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.31/CLIProxyAPI_8.1.31_darwin_aarch64.tar.gz"
      sha256 "e0e4f3a13b8d13306547d9b43e434f6c914695349eb3016261c89a164661c792"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.31/CLIProxyAPI_8.1.31_linux_amd64.tar.gz"
      sha256 "bda7e6a0c1f706afeef2034e4493972c2422a53748c3d843543ec4ea4aca3bb6"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.31/CLIProxyAPI_8.1.31_linux_aarch64.tar.gz"
      sha256 "a7c829d109a723defd29961f2a5f372c625cacadb30eb68658f4656770993b23"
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
    assert_match "CLIProxyAPI Version: 8.1.31", shell_output("#{bin}/cliproxyapi version")
  end
end
