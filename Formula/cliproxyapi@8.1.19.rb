class CliproxyapiAT8119 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.19"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.19/CLIProxyAPI_8.1.19_darwin_amd64.tar.gz"
      sha256 "fdcbd9f301e4c0f5c31c95791d38289a48883c7a6c8771b6a580507ec5f5fff5"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.19/CLIProxyAPI_8.1.19_darwin_aarch64.tar.gz"
      sha256 "aeff63f6dbaa4caf5ab54f89e5058e9a670cf3f25f5dc41e97958e609620ee82"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.19/CLIProxyAPI_8.1.19_linux_amd64.tar.gz"
      sha256 "12e7cd57dd84395273ae082cf3e22eb12ab58cb34081927ff1fff105e26dd541"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.19/CLIProxyAPI_8.1.19_linux_aarch64.tar.gz"
      sha256 "ff6e2d13c4963c3d7b8ab13aa305742cc045c7653f7c02324f8ff984b4003e7c"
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
    assert_match "CLIProxyAPI Version: 8.1.19", shell_output("#{bin}/cliproxyapi version")
  end
end
