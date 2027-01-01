class CliproxyapiAT8143 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.43"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.43/CLIProxyAPI_8.1.43_darwin_amd64.tar.gz"
      sha256 "9fbfe1ea60a7486a1ea0d6dbb580e6457de02d4031ee81b5555e15669aaec78f"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.43/CLIProxyAPI_8.1.43_darwin_aarch64.tar.gz"
      sha256 "80a650fde854bfc77697a1d97c0cb4341f2f5eb694b2c54b726929f903557e97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.43/CLIProxyAPI_8.1.43_linux_amd64.tar.gz"
      sha256 "52d1f57d8ba8d295ca5464180a4f867969d9ea3b4de4d6839d65370ee32f1e3a"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.43/CLIProxyAPI_8.1.43_linux_aarch64.tar.gz"
      sha256 "390dee855771640fc4f9e54e80d25d197b8e5a3b3563c4e9294e3f49597a7408"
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
    assert_match "CLIProxyAPI Version: 8.1.43", shell_output("#{bin}/cliproxyapi version")
  end
end
