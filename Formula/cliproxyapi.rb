class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.17"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.17/CLIProxyAPI_8.1.17_darwin_amd64.tar.gz"
      sha256 "27210e8f07f0353f42fc598e68179ab6ee4dcc76c64a556dfd38c328d49edf73"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.17/CLIProxyAPI_8.1.17_darwin_aarch64.tar.gz"
      sha256 "275055a3e8e9e86a4d763534213ceca0db81df4f63b5274b8a854f5df3a7b498"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.17/CLIProxyAPI_8.1.17_linux_amd64.tar.gz"
      sha256 "19c8352a616bc1e6f83b407be72c572004689255148fab52843fd8af86a9d8e2"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.17/CLIProxyAPI_8.1.17_linux_aarch64.tar.gz"
      sha256 "bb643fa9e111e91bafee719d533204d87fe59c7176ce52ef2a811f147a827956"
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
    assert_match "CLIProxyAPI Version: 8.1.17", shell_output("#{bin}/cliproxyapi version")
  end
end
