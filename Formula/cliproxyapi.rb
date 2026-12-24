class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.37"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.37/CLIProxyAPI_8.1.37_darwin_amd64.tar.gz"
      sha256 "559d9342e5b2956935b7c68ac6b5dab1a399d88b8356f58972a9779a301b3187"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.37/CLIProxyAPI_8.1.37_darwin_aarch64.tar.gz"
      sha256 "2b738c49af3e391e7bc6dd64148e03145fa080bd663bc97567dfc5b1aac34537"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.37/CLIProxyAPI_8.1.37_linux_amd64.tar.gz"
      sha256 "e63e89304a3be3a43351acc6a204b6a84b54759ce220fae53e7e99fda5548044"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.37/CLIProxyAPI_8.1.37_linux_aarch64.tar.gz"
      sha256 "d565cb943f420bae23ed3bbc29f9842c93c8fc105b95d52578447209f855e837"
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
    assert_match "CLIProxyAPI Version: 8.1.37", shell_output("#{bin}/cliproxyapi version")
  end
end
