class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.41"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.41/CLIProxyAPI_8.1.41_darwin_amd64.tar.gz"
      sha256 "4566b19e36e6a2e0ac1d3c7dc26bd9c99ebdd006427a6c7cb1e0a4a819bf754d"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.41/CLIProxyAPI_8.1.41_darwin_aarch64.tar.gz"
      sha256 "983718fc1c2abf39697fa1490a657f0ae5260028c3165d6fa8a11a6cf2fcc9fb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.41/CLIProxyAPI_8.1.41_linux_amd64.tar.gz"
      sha256 "184393a5f5496c6745be2cc8724def851edfda3e648e9ca51da33d0f6341dee1"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.41/CLIProxyAPI_8.1.41_linux_aarch64.tar.gz"
      sha256 "fa56acc92a2f3f921e852dbed4e3191941e41548f916ae411110862f25951432"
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
    assert_match "CLIProxyAPI Version: 8.1.41", shell_output("#{bin}/cliproxyapi version")
  end
end
