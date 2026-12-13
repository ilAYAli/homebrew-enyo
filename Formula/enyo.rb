# Enyo 89f330e. Written by scripts/update_tap.sh in ilAYAli/Enyo.
class Enyo < Formula
  desc "UCI chess engine with NNUE evaluation"
  homepage "https://github.com/ilAYAli/Enyo"
  url "https://github.com/ilAYAli/Enyo/releases/download/89f330e/enyo-89f330e-macos-apple-m1.tar.gz"
  version "2026.12.13.2227"
  sha256 "ac986124a7811bea568e64f50afcf40cedb2857a3a62c8fecd5282d5f2ce416c"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "enyo-89f330e-macos-apple-m1" => "enyo"
  end

  test do
    assert_match "Nodes searched", shell_output("#{bin}/enyo bench")
  end
end
