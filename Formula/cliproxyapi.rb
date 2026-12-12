class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.22"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.22/CLIProxyAPI_8.1.22_darwin_amd64.tar.gz"
      sha256 "d3559ef31ec6436d4d54c9edf929a891d2e11e61b843b2dc19b8e3d5d712c336"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.22/CLIProxyAPI_8.1.22_darwin_aarch64.tar.gz"
      sha256 "e4c14ff6d55c4e739c4767c9d2fbc3aab6c5f069ac6085ec38ec26f758a16ee3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.22/CLIProxyAPI_8.1.22_linux_amd64.tar.gz"
      sha256 "89fe1adc743b9219712f0e3bf9d4450be60c7f40cf82f7b150bfdc856f110597"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.22/CLIProxyAPI_8.1.22_linux_aarch64.tar.gz"
      sha256 "dc655428011162dfe70792a1a47e93d4eef33b26a89ef087489014ebf77be084"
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
    assert_match "CLIProxyAPI Version: 8.1.22", shell_output("#{bin}/cliproxyapi version")
  end
end
