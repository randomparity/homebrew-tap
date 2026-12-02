class Bzr < Formula
  desc "CLI for Bugzilla, inspired by gh"
  homepage "https://github.com/randomparity/bzr"
  license "MIT"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://github.com/randomparity/bzr/releases/download/v0.11.0/bzr-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "dc7ee32833ed3ee067bb8d9fa8a78895e499e1d7692dee3f33817295e69eb863"
    end
    on_intel do
      # No prebuilt Intel macOS binary — fall back to a source build.
      url "https://github.com/randomparity/bzr/archive/refs/tags/v0.11.0.tar.gz"
      sha256 "329b973213028d954f4780fe02c2a81028cc79d6a11a9f1ed1379c660b6ea080"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/randomparity/bzr/releases/download/v0.11.0/bzr-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45c126f1b12caefab3349b6d1c65d657f7626feb93f6c299940c068cb02556ad"
    end
    on_intel do
      url "https://github.com/randomparity/bzr/releases/download/v0.11.0/bzr-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ae4537e17ba882510aa0c06fa183e5e0dedec14aec03c85706a5000263d761e"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      ENV["CARGO_TARGET_DIR"] = buildpath/"target"
      system "cargo", "install", "--locked", "--root", prefix, "--path", "."
      system "cargo", "run", "-p", "xtask", "--no-default-features", "--release", "--",
             "man", "--out", "#{buildpath}/man/man1"
      man1.install Dir["#{buildpath}/man/man1/*.1"]
    else
      bin.install "bzr"
      man1.install Dir["man/man1/*.1"]
    end
  end

  test do
    assert_match "bzr", shell_output("#{bin}/bzr --version")
  end
end
