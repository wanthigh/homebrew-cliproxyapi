class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.40"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.40/CLIProxyAPI_8.1.40_darwin_amd64.tar.gz"
      sha256 "3eb6924fd7e4d435b0dd5d1658ee757d22d77045ea0ed28c3dabb61f883d1a56"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.40/CLIProxyAPI_8.1.40_darwin_aarch64.tar.gz"
      sha256 "3a1331d5d78dc5388e4ca10a847157d4c3f18e721f139476c69cc685ce5f329e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.40/CLIProxyAPI_8.1.40_linux_amd64.tar.gz"
      sha256 "12f37b25f34401284bb98c6848a96abd817fe54c2df86f698b80ba0e4e485d62"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.40/CLIProxyAPI_8.1.40_linux_aarch64.tar.gz"
      sha256 "024383924a96de212417c578734c7b293a310a34a586b6360958e31139d3d088"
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
    assert_match "CLIProxyAPI Version: 8.1.40", shell_output("#{bin}/cliproxyapi version")
  end
end
