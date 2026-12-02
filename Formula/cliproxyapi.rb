class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.12"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.12/CLIProxyAPI_8.1.12_darwin_amd64.tar.gz"
      sha256 "20e6739c9dc8000fbde4855dbbed98260042d8e65c8666b43350b959b5965cef"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.12/CLIProxyAPI_8.1.12_darwin_aarch64.tar.gz"
      sha256 "690f5c6f3ce2380e6e9102bbf68394bf4297551df938e1be004cb4fe49601e40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.12/CLIProxyAPI_8.1.12_linux_amd64.tar.gz"
      sha256 "0632a5ddb077b2ed2e8be4545a555407d2117da2e976dd80ec200116817e42ec"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.12/CLIProxyAPI_8.1.12_linux_aarch64.tar.gz"
      sha256 "365bf58cf027b94e4d29dc478932bbd1e4ee909beba00c7c39ad04d922d534ab"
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
    assert_match "CLIProxyAPI Version: 8.1.12", shell_output("#{bin}/cliproxyapi version")
  end
end
