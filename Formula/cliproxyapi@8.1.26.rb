class CliproxyapiAT8126 < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.26"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.26/CLIProxyAPI_8.1.26_darwin_amd64.tar.gz"
      sha256 "270bd87b189faa2935a9878ae1b2950332713aa861836b2a8cef711336f84b8f"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.26/CLIProxyAPI_8.1.26_darwin_aarch64.tar.gz"
      sha256 "39eafe84009dd38cc18c834b35193ee0c602766da2060545760616af9da8ddfb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.26/CLIProxyAPI_8.1.26_linux_amd64.tar.gz"
      sha256 "56aaaaa51647973d860405cd91d257cc4ba8563f83469e33662137b50e0429d7"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.26/CLIProxyAPI_8.1.26_linux_aarch64.tar.gz"
      sha256 "25e1f262fc38a460731a172395eedd5b0d495c9a2c19b9380fd7b84459862449"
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
    assert_match "CLIProxyAPI Version: 8.1.26", shell_output("#{bin}/cliproxyapi version")
  end
end
