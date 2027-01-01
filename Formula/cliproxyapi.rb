class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.44"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.44/CLIProxyAPI_8.1.44_darwin_amd64.tar.gz"
      sha256 "c0b3bc409db878303c9fbccbdf7026cd03445654b696e7b5a7e065527da25087"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.44/CLIProxyAPI_8.1.44_darwin_aarch64.tar.gz"
      sha256 "c3ad7cceabe39cc91a25af43c833b1cd9737e74eaaee479fc8f8d6ac03c871c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.44/CLIProxyAPI_8.1.44_linux_amd64.tar.gz"
      sha256 "a9fc5695472932eb976ad43c9a413af4899682e14f9e007c5aec381714c04f91"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.44/CLIProxyAPI_8.1.44_linux_aarch64.tar.gz"
      sha256 "f9fd9d72860c5f0aa5dba92398a2f5473d6face2c814768e346285c82766b229"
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
    assert_match "CLIProxyAPI Version: 8.1.44", shell_output("#{bin}/cliproxyapi version")
  end
end
