class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.20"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.20/CLIProxyAPI_8.1.20_darwin_amd64.tar.gz"
      sha256 "9d0008fffa08156ade6c9712eaf39800ed891b5ecd854e1115905470f5647b16"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.20/CLIProxyAPI_8.1.20_darwin_aarch64.tar.gz"
      sha256 "7d247127f44a30e0f120b45e0e7ec25514ff7b6bc4707816d8c81c989f72c8b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.20/CLIProxyAPI_8.1.20_linux_amd64.tar.gz"
      sha256 "728b1601d5b58650d62f5d64ca2425d2e9483decf1800415b5648b256f80d892"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.20/CLIProxyAPI_8.1.20_linux_aarch64.tar.gz"
      sha256 "c7d6c361fd8213402029cabdd67bb7610548b585151d43bf32763c567a71d133"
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
    assert_match "CLIProxyAPI Version: 8.1.20", shell_output("#{bin}/cliproxyapi version")
  end
end
