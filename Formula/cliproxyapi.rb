class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.36"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.36/CLIProxyAPI_8.1.36_darwin_amd64.tar.gz"
      sha256 "cd169ca21f184ec3800f92ea19a6219334750e6a37e41e7c16474a3b58591b3d"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.36/CLIProxyAPI_8.1.36_darwin_aarch64.tar.gz"
      sha256 "b7fd03cba8790098cf9462dfab4dfd4c39cf4df56ad784d93a2967130f60775e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.36/CLIProxyAPI_8.1.36_linux_amd64.tar.gz"
      sha256 "def5fbd8a5f95e25430ec98f886ee792751cddce994f7469bd7587c963713632"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.36/CLIProxyAPI_8.1.36_linux_aarch64.tar.gz"
      sha256 "858af61f047a3f6380f0a3553754799fb53638f185925741cdd4b1eff954e4af"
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
    assert_match "CLIProxyAPI Version: 8.1.36", shell_output("#{bin}/cliproxyapi version")
  end
end
