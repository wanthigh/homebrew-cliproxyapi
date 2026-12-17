class CliproxyapiAT8130 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.30"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.30/CLIProxyAPI_8.1.30_darwin_amd64.tar.gz"
      sha256 "b4ff26f75ed70cf7476a82bcf6a08c4dd701da528b0d0610a8774afd416975b5"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.30/CLIProxyAPI_8.1.30_darwin_aarch64.tar.gz"
      sha256 "51eb9dba29c3999411b51a853c5095e489fd93557fac675eb32aabdd925392c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.30/CLIProxyAPI_8.1.30_linux_amd64.tar.gz"
      sha256 "b457a9e1ec29f548031c60ce406d653d5738270c0dbef72164d53e1a2237f995"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.30/CLIProxyAPI_8.1.30_linux_aarch64.tar.gz"
      sha256 "55e0a3eb75bd108a024303cbefa7105dbc8ea20a38a7e0dd0a29ffacc9d8da7d"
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
    assert_match "CLIProxyAPI Version: 8.1.30", shell_output("#{bin}/cliproxyapi version")
  end
end
