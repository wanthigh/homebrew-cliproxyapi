class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.38"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.38/CLIProxyAPI_8.1.38_darwin_amd64.tar.gz"
      sha256 "adddb2930503be4761ff7bf6696e74b9c4ac60442e145e885be510ea111be2ce"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.38/CLIProxyAPI_8.1.38_darwin_aarch64.tar.gz"
      sha256 "7e32e3f66417e062242dff91dce29736133507a3f31e3767e582f4e0044da5fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.38/CLIProxyAPI_8.1.38_linux_amd64.tar.gz"
      sha256 "ed473af2e2a0e6f5cc36316dc7c4a8bde63883672d45c4aa46053c8006bb993a"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.38/CLIProxyAPI_8.1.38_linux_aarch64.tar.gz"
      sha256 "fe4b027680946064e0ac0f7057baa16760dbf2f637e0b88d80e29e42e57059f2"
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
    assert_match "CLIProxyAPI Version: 8.1.38", shell_output("#{bin}/cliproxyapi version")
  end
end
