class YunduDaemon < Formula
  desc "Local cross-platform CLI and runtime daemon for agents.yunduapi.dev"
  homepage "https://agents.yunduapi.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.yunduapi.dev/v0.1.0/yundu-daemon-aarch64-apple-darwin.tar.gz"
      mirror "https://github.com/yundu-ai/yundu-daemon/releases/download/v0.1.0/yundu-daemon-aarch64-apple-darwin.tar.gz"
      sha256 "4d69c7453f268e85d9d96d65b54d67056b2ba0675984046b575c4ea326482535"
    end
    on_intel do
      url "https://downloads.yunduapi.dev/v0.1.0/yundu-daemon-x86_64-apple-darwin.tar.gz"
      mirror "https://github.com/yundu-ai/yundu-daemon/releases/download/v0.1.0/yundu-daemon-x86_64-apple-darwin.tar.gz"
      sha256 "8203a47bfa2c62bb0e75ba5d6c5ede44093236cf3b6b1783b5d2efe031226710"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.yunduapi.dev/v0.1.0/yundu-daemon-aarch64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/yundu-ai/yundu-daemon/releases/download/v0.1.0/yundu-daemon-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6180ab86a5d145d5fd2393c302f85181a800e2468b343a2fb8544b7260e9a87"
    end
    on_intel do
      url "https://downloads.yunduapi.dev/v0.1.0/yundu-daemon-x86_64-unknown-linux-musl.tar.gz"
      mirror "https://github.com/yundu-ai/yundu-daemon/releases/download/v0.1.0/yundu-daemon-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0fc296fdcc37a5e584d6cac881585794871b00bd350e7d3524a05428bb9e89dd"
    end
  end

  def install
    bin.install "yundu"
    bin.install_symlink "yundu" => "yundu-daemon"
    generate_completions_from_executable(bin/"yundu", "completions")
  end

  def caveats
    <<~EOS
      Quickstart:
        yundu auth login
        yundu repo add /path/to/local/repo
        yundu doctor
        yundu daemon start

      A compatibility symlink `yundu-daemon` -> `yundu` is also installed.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yundu --version")
    assert_match '"ok": true', shell_output("#{bin}/yundu --json doctor --offline")
  end
end
