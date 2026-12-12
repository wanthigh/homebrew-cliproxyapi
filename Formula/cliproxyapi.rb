class Cliproxyapi < Formula
  desc "Wrap Gemini CLI, Codex, Claude Code, Qwen Code as an API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  version "8.1.23"

  on_macos do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.23/CLIProxyAPI_8.1.23_darwin_amd64.tar.gz"
      sha256 "9dfebec66113bc611c247cf805aef5d5c62194475e16c016c83cf25cc2a17d2f"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.23/CLIProxyAPI_8.1.23_darwin_aarch64.tar.gz"
      sha256 "f519c572bfaa06244e9ce9c2146255e6b628bd5f034138d8c983b2eb4b610619"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.23/CLIProxyAPI_8.1.23_linux_amd64.tar.gz"
      sha256 "29bf9f8e78220c627e3bb04e7a9cded00daa0286e7cbdd6fb590abbd1d01ebb2"
    end
    on_arm do
      url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.23/CLIProxyAPI_8.1.23_linux_aarch64.tar.gz"
      sha256 "69595e2bd2d9f96bf97ab0c62f6c17030df1ed39f249d7930212845561a8a2d8"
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
    assert_match "CLIProxyAPI Version: 8.1.23", shell_output("#{bin}/cliproxyapi version")
  end
end
