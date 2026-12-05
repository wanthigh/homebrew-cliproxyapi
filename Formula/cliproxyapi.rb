class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.16"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.16/CLIProxyAPI_8.1.16_darwin_amd64.tar.gz"
      sha256 "176f6e9cd64f92ba6578a668bba6cd45e033449cb3ab365b2f1fbe9e2461c1be"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.16/CLIProxyAPI_8.1.16_darwin_aarch64.tar.gz"
      sha256 "2e53cc6104a5d1c19c1bcd18819261732d3c8594161d29a9260a5d13cffc4fa6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.16/CLIProxyAPI_8.1.16_linux_amd64.tar.gz"
      sha256 "549a7c762f54f47a2b92bca7c2cca66ebe1af8fa28df5ecf0ff134d658e341de"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.16/CLIProxyAPI_8.1.16_linux_aarch64.tar.gz"
      sha256 "0bb0da52a20d474238afe28bf9c823274dd878f0c4452e4267ff1045927ec577"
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
    assert_match "CLIProxyAPI Version: 8.1.16", shell_output("#{bin}/cliproxyapi version")
  end
end
