class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.2.0"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.0/CLIProxyAPI_8.2.0_darwin_amd64.tar.gz"
      sha256 "b290fd1361e04eee118649d58b3125f954f431bcc9a9e0d908a9575c01674ba6"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.0/CLIProxyAPI_8.2.0_darwin_aarch64.tar.gz"
      sha256 "d882f85dfd0c3d37c4cb25d64abe2567d2cb36d23a397c0ea1673e9b96add385"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.0/CLIProxyAPI_8.2.0_linux_amd64.tar.gz"
      sha256 "e8cab3bb4478fbc44ada97e7573e4490646943543eb53a21facde8c96b6ccd4a"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.0/CLIProxyAPI_8.2.0_linux_aarch64.tar.gz"
      sha256 "b50e4f3d5889d5762c90e5ab1e5f132475e446522f1bfa6a0a79d1a44e3a0d66"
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
    assert_match "CLIProxyAPI Version: 8.2.0", shell_output("#{bin}/cliproxyapi version")
  end
end
