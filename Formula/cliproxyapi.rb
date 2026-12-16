class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.29"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.29/CLIProxyAPI_8.1.29_darwin_amd64.tar.gz"
      sha256 "a5e402801a2e8151f27a6947578d551e314bdf4395e314d103d07c33921dc923"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.29/CLIProxyAPI_8.1.29_darwin_aarch64.tar.gz"
      sha256 "cb86a78166cf96ba8f11dc350f729f7e72a66ec55af1f3bf0f4683d9b032b84f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.29/CLIProxyAPI_8.1.29_linux_amd64.tar.gz"
      sha256 "bcc6d6e4a47312ff8cdee2e269419f80210c84b88422f53a44f6591cb7176a77"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.29/CLIProxyAPI_8.1.29_linux_aarch64.tar.gz"
      sha256 "2b2923083189a753878780e6aa58108e5436a37af9386fc0e59296f58fc603d9"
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
    assert_match "CLIProxyAPI Version: 8.1.29", shell_output("#{bin}/cliproxyapi version")
  end
end
