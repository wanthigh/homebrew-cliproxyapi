class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.18"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.18/CLIProxyAPI_8.1.18_darwin_amd64.tar.gz"
      sha256 "0d964c9d6ead108f9e95a2d5637bb77b17e991b14506f51b5625151d191cb136"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.18/CLIProxyAPI_8.1.18_darwin_aarch64.tar.gz"
      sha256 "dedbb5b69e4f84dfc3624a9f3daff60b185df7e88c358c42948fe858b0cbaafb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.18/CLIProxyAPI_8.1.18_linux_amd64.tar.gz"
      sha256 "67ee9854c9ce27646a42d9a42d274a463d5120e4824ecf7289a6edb3f9ce7c1c"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.18/CLIProxyAPI_8.1.18_linux_aarch64.tar.gz"
      sha256 "917b530a14111b1a27d3f0e24a1623685936bdff324044c2a1bd09b7dabf0301"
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
    assert_match "CLIProxyAPI Version: 8.1.18", shell_output("#{bin}/cliproxyapi version")
  end
end
