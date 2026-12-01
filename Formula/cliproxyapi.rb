class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.11"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.11/CLIProxyAPI_8.1.11_darwin_amd64.tar.gz"
      sha256 "9ed9d7baa7ffa1adbfbd8805f276c1e35dc0f93616d26431ae5198ca6be18113"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.11/CLIProxyAPI_8.1.11_darwin_aarch64.tar.gz"
      sha256 "4994f1238622e926bc2434ae4491d5bcadc1153726bc389da638d915de7d6ae4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.11/CLIProxyAPI_8.1.11_linux_amd64.tar.gz"
      sha256 "413014c2c65798a49ba4d2727c981da440fb856a8416ca92cd0a0b96aaa65af2"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.11/CLIProxyAPI_8.1.11_linux_aarch64.tar.gz"
      sha256 "18ae208ace5df35ddf8ecfca82ef5dbf4aadedb02042ce4c836b5d7161934547"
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
    assert_match "CLIProxyAPI Version: 8.1.11", shell_output("#{bin}/cliproxyapi version")
  end
end
