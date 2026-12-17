# Enyo 0.2. Written by scripts/update_tap.sh in ilAYAli/Enyo.
class Enyo < Formula
  desc "UCI chess engine with NNUE evaluation"
  homepage "https://github.com/ilAYAli/Enyo"
  url "https://github.com/ilAYAli/Enyo/releases/download/v0.2/enyo-0.2-macos-apple-m1.tar.gz"
  version "2026.12.17.1035"
  sha256 "8c7292570e4cafcf280c18412fb6a253b5defa80dec50e0ca14c082db203cddc"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "enyo-0.2-macos-apple-m1" => "enyo"
  end

  test do
    assert_match "Nodes searched", shell_output("#{bin}/enyo bench")
  end
end
