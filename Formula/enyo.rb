# Enyo d6b4a81. Written by scripts/update_tap.sh in ilAYAli/Enyo.
class Enyo < Formula
  desc "UCI chess engine with NNUE evaluation"
  homepage "https://github.com/ilAYAli/Enyo"
  url "https://github.com/ilAYAli/Enyo/releases/download/d6b4a81/enyo-d6b4a81-macos-apple-m1.tar.gz"
  version "2026.12.11.2223"
  sha256 "440f8e8db5477544854ca61f56e4aa117bb15c33abc86f0ccfbd33668cf97585"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "enyo-d6b4a81-macos-apple-m1" => "enyo"
  end

  test do
    assert_match "Nodes searched", shell_output("#{bin}/enyo bench")
  end
end
