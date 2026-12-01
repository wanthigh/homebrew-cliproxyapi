class CliproxyapiAT8110 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.10"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.10/CLIProxyAPI_8.1.10_darwin_amd64.tar.gz"
      sha256 "bd6d7b37799620f1d57102f5163cc40a5ad7b1b84f9c79c4da80906e729f9a75"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.10/CLIProxyAPI_8.1.10_darwin_aarch64.tar.gz"
      sha256 "416d4fc350978f2d8dad9af4230dfa47d59e37a744d32abc3370a1ca620f9c81"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.10/CLIProxyAPI_8.1.10_linux_amd64.tar.gz"
      sha256 "ca57c78b58bbcb4078694c444caadc62d62a43311e185255e8524942ac705b69"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.10/CLIProxyAPI_8.1.10_linux_aarch64.tar.gz"
      sha256 "da436d88e993eb9d76c7edf267ff79047e9ac0d211ff21a3a6c265a670e24fd3"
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
    assert_match "CLIProxyAPI Version: 8.1.10", shell_output("#{bin}/cliproxyapi version")
  end
end
