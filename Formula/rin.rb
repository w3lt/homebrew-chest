class Rin < Formula
  desc "Deploy and manage your team of AI agents"
  homepage "https://github.com/w3lt/rin"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/w3lt/rin/releases/download/v0.2.2/rin-aarch64-apple-darwin.tar.gz"
      sha256 "abaddae1c1584b10d5288e459372c7d88609925d3525959462f3dbe491499456"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/w3lt/rin/releases/download/v0.2.2/rin-x86_64-unknown-linux-musl.tar.gz"
      sha256 "75ca69cb0259e70c86b302b21a1fa026a4cf99ac94fa1f86245c46b23dd38860"
    end

    on_arm do
      url "https://github.com/w3lt/rin/releases/download/v0.2.2/rin-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb311a1b7fc8607c977da45bfbaeee9b1281a05555da2873e4734f0707b38b54"
    end
  end

  deny_network_access!

  def install
    bin.install "rin"
    generate_completions_from_executable(bin/"rin", "completions")
  end

  test do
    assert_match(/usage:/i, shell_output("#{bin}/rin --help"))
  end
end
