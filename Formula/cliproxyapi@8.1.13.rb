class CliproxyapiAT8113 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.13"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.13/CLIProxyAPI_8.1.13_darwin_amd64.tar.gz"
      sha256 "5f8bea6c505b74ab219b67d380760a71f485d3180ec551dd953707fce214569a"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.13/CLIProxyAPI_8.1.13_darwin_aarch64.tar.gz"
      sha256 "353b042d28108547a2e8a1ea1b50b66fd04a9096681de4456f03df402ca40a8b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.13/CLIProxyAPI_8.1.13_linux_amd64.tar.gz"
      sha256 "27b21577cc3b25b594a2b028d2e96b0f299b5e40e1d9722dff5a1cb7d0035ee8"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.13/CLIProxyAPI_8.1.13_linux_aarch64.tar.gz"
      sha256 "51cfbbeffd104fde7a3829116130453d8aae46e841666a0080c6960f2b3f96bf"
    end
  end

  def install
    bin.install "cli-proxy-api" => "cliproxyapi"
  end

  service do
    run [opt_bin/"cliproxyapi", "-config", etc/"cliproxyapi.conf"]
    keep_alive true
  end

  test do
    assert_match "CLIProxyAPI Version: 8.1.13", shell_output("#{bin}/cliproxyapi version")
  end
end
