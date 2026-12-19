class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.32"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.32/CLIProxyAPI_8.1.32_darwin_amd64.tar.gz"
      sha256 "b6c2d092da74ad57c1f475f789955ffced86099aacae40b4df553df9101bcc02"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.32/CLIProxyAPI_8.1.32_darwin_aarch64.tar.gz"
      sha256 "56b6eb8c1bcc74d72d9f1e3bc475fdd78aa09deff8caa011832a4953551acc87"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.32/CLIProxyAPI_8.1.32_linux_amd64.tar.gz"
      sha256 "cad096f8c2dc56615f5391edaa446d8c97a1b784536cb6f3ed9f163c7c620e6a"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.32/CLIProxyAPI_8.1.32_linux_aarch64.tar.gz"
      sha256 "ec798323c011688fce1032803fd9dcffa1068f92dca75523233f76c85f5e58da"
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
    assert_match "CLIProxyAPI Version: 8.1.32", shell_output("#{bin}/cliproxyapi version")
  end
end
