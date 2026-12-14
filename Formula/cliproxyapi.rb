class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.25"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.25/CLIProxyAPI_8.1.25_darwin_amd64.tar.gz"
      sha256 "e9832ba9ce897ed5214ded35995b19e4697548743f0d3cd51a844352a9ddf987"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.25/CLIProxyAPI_8.1.25_darwin_aarch64.tar.gz"
      sha256 "224a20398e16925af16285773f336bb04bfcce6f67d52c51fbcb67d55d448de4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.25/CLIProxyAPI_8.1.25_linux_amd64.tar.gz"
      sha256 "491ffe7c70a6a1d37f640d77db8ae7c12c94f02ac07c8eae9e46d8b957fe24de"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.25/CLIProxyAPI_8.1.25_linux_aarch64.tar.gz"
      sha256 "3deb4423b0d91fec531e8f047d34ba1fb0bb2d1e18c263dabe4990a8e85fd71e"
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
    assert_match "CLIProxyAPI Version: 8.1.25", shell_output("#{bin}/cliproxyapi version")
  end
end
