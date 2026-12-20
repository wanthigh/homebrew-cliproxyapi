class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.33"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.33/CLIProxyAPI_8.1.33_darwin_amd64.tar.gz"
      sha256 "501bb69d9a5e07b344b8af2287b963ddcaef9af88f58051df162a02c80d2845d"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.33/CLIProxyAPI_8.1.33_darwin_aarch64.tar.gz"
      sha256 "8d492d38b79cd442cdb7898412b11d06fb515985855a6f4707959061728a9038"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.33/CLIProxyAPI_8.1.33_linux_amd64.tar.gz"
      sha256 "a996a1489b2feeab76556dc4c18e9dfc138db37e54298fb4e67b726d23c57e2a"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.33/CLIProxyAPI_8.1.33_linux_aarch64.tar.gz"
      sha256 "09468b9fc69985a8beebfcfc3954b891c93c1de52093b3f99b4cd4da0fb70171"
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
    assert_match "CLIProxyAPI Version: 8.1.33", shell_output("#{bin}/cliproxyapi version")
  end
end
