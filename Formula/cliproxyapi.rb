class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.15"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.15/CLIProxyAPI_8.1.15_darwin_amd64.tar.gz"
      sha256 "dc770ff9a08d7a68050b4564a5281f29d00a23b6e2e7bfcb506a55f20fd9a616"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.15/CLIProxyAPI_8.1.15_darwin_aarch64.tar.gz"
      sha256 "88ad1563ce06045fa66695b74cfed5970347026b628b7c16eecc0ec8c812791d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.15/CLIProxyAPI_8.1.15_linux_amd64.tar.gz"
      sha256 "7df6aaf5a9bb31d0dd7b1504ef8698324a838dfb659811900f7e38c89af940ac"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.15/CLIProxyAPI_8.1.15_linux_aarch64.tar.gz"
      sha256 "522a0aa3b7a9e97eb5e688acfebb3e17b1935d783a9622416f788c7d8b37971b"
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
    assert_match "CLIProxyAPI Version: 8.1.15", shell_output("#{bin}/cliproxyapi version")
  end
end
