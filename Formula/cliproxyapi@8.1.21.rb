class CliproxyapiAT8121 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.21"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.21/CLIProxyAPI_8.1.21_darwin_amd64.tar.gz"
      sha256 "e042fe6bfb52967c5e050ce903f121cd3588772476035e0d8c0ff90f6c220e9b"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.21/CLIProxyAPI_8.1.21_darwin_aarch64.tar.gz"
      sha256 "3a5b7fe53f4d192794439d7b956ac2e73333d46a0ccd2f4482fb964ced8ca958"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.21/CLIProxyAPI_8.1.21_linux_amd64.tar.gz"
      sha256 "a232aaf57e6cd591c66227c0b18c40e49eaba6dd65a9a50861a651cbec35f3b3"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.21/CLIProxyAPI_8.1.21_linux_aarch64.tar.gz"
      sha256 "eb0aa001424c81364484d58359764e5ad07523c3b33d952541c31ecede8304e7"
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
    assert_match "CLIProxyAPI Version: 8.1.21", shell_output("#{bin}/cliproxyapi version")
  end
end
