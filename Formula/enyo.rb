# Enyo 0.1. Written by scripts/update_tap.sh in ilAYAli/Enyo.
class Enyo < Formula
  desc "UCI chess engine with NNUE evaluation"
  homepage "https://github.com/ilAYAli/Enyo"
  url "https://github.com/ilAYAli/Enyo/releases/download/v0.1/enyo-0.1-macos-apple-m1.tar.gz"
  version "2026.12.14.0355"
  sha256 "deeaf0f6533e6de0dcafa3b3a48be481dc6a8c08a8842f2727186aea9844358d"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "enyo-0.1-macos-apple-m1" => "enyo"
  end

  test do
    assert_match "Nodes searched", shell_output("#{bin}/enyo bench")
  end
end
