class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.35"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.35/CLIProxyAPI_8.1.35_darwin_amd64.tar.gz"
      sha256 "199054591ebba64c36c910b19a25f22cb6cec65acd9fece32b135c345f95dd69"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.35/CLIProxyAPI_8.1.35_darwin_aarch64.tar.gz"
      sha256 "0e5ecd8c327bdc2a29509b960d204d82ac0833ddef24e3e09dec38dcb0ad9671"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.35/CLIProxyAPI_8.1.35_linux_amd64.tar.gz"
      sha256 "9dfbfa57a837fbb444a4ade0ac8a654329456fd04bd3c93800aa67b480f9dbaf"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.35/CLIProxyAPI_8.1.35_linux_aarch64.tar.gz"
      sha256 "060890f2d3019e700d6ca5cfa3d01eb1f48f1f918614f1c71263b47619651f90"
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
    assert_match "CLIProxyAPI Version: 8.1.35", shell_output("#{bin}/cliproxyapi version")
  end
end
