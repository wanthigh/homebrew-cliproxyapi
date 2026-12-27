class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.39"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.39/CLIProxyAPI_8.1.39_darwin_amd64.tar.gz"
      sha256 "df26df036aaea9a28ae29fd30496e91ce0a433c4d5b8c5341d3e3a2f12121c41"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.39/CLIProxyAPI_8.1.39_darwin_aarch64.tar.gz"
      sha256 "f8fbb76cb3557f8cd4fa7b0770bb327016f825a71e0accccb04e32e7d2080a90"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.39/CLIProxyAPI_8.1.39_linux_amd64.tar.gz"
      sha256 "006c1888aa6e1f7cb6f4ae362fc73671a858a39b7167fa9edabc50df5b74055b"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.39/CLIProxyAPI_8.1.39_linux_aarch64.tar.gz"
      sha256 "cbfb968a0f2dcf8cd3c67f0c7e82b25edbe93a245c133fcd522889d4385ff56f"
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
    assert_match "CLIProxyAPI Version: 8.1.39", shell_output("#{bin}/cliproxyapi version")
  end
end
