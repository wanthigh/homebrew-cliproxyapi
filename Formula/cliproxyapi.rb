class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.9"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.9/CLIProxyAPI_8.1.9_darwin_amd64.tar.gz"
      sha256 "65dc5dce1f1d94c87e9f6c1050438bc652da7628d570b3f6c2f44c7991b0fbb6"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.9/CLIProxyAPI_8.1.9_darwin_aarch64.tar.gz"
      sha256 "32e098b47a2879e210022f6fe58a1c9d7b602da6706d59fd2449ccae8cfc72c1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.9/CLIProxyAPI_8.1.9_linux_amd64.tar.gz"
      sha256 "9077796bd23ed3395ca3b9b7be4ce5b0af8e056fbe6dbd77a6297cc7ba22db16"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.9/CLIProxyAPI_8.1.9_linux_aarch64.tar.gz"
      sha256 "b9ffc271cf859c7a9457fe8f712dc35d0b330d829a1714d4eae3af6cf0a82ee5"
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
    assert_match "CLIProxyAPI Version: 8.1.9", shell_output("#{bin}/cliproxyapi version")
  end
end
