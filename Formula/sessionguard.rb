class Sessionguard < Formula
  desc "System-level daemon that keeps AI coding sessions intact when projects move"
  homepage "https://github.com/PilotDevo/sessionguard"
  version "0.11.1"
  license "MIT"

  deprecate! date: "2026-12-08", because: :repo_archived

  on_macos do
    on_arm do
      url "https://github.com/PilotDevo/sessionguard/releases/download/v#{version}/sessionguard-aarch64-apple-darwin.tar.gz"
      sha256 "503da284fe98ec036db965ea377b93becc15b980e8cdcff9b0e06a376d55fb3e"
    end
    on_intel do
      url "https://github.com/PilotDevo/sessionguard/releases/download/v#{version}/sessionguard-x86_64-apple-darwin.tar.gz"
      sha256 "bf162bb14d7b2614d2a34d13ee54ff6b22898b31acde4f6a0fc97c34512812fd"
    end
  end

  on_linux do
    url "https://github.com/PilotDevo/sessionguard/releases/download/v#{version}/sessionguard-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8c5cdabab5cab40e4a2e82a6a89789d204211e647eda09f1b7f1ef52e60da7e9"
  end

  def install
    bin.install "sessionguard"
  end

  def caveats
    <<~EOS
      SessionGuard is archived and unmaintained. Do not use it with Codex:
      its Codex re-key leaves Codex's session index out of sync.
      See https://github.com/PilotDevo/sessionguard#readme
    EOS
  end

  test do
    assert_match "sessionguard #{version}", shell_output("#{bin}/sessionguard version")
  end
end
