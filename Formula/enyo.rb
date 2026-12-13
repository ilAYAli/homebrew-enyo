# Enyo 12ff196. Written by scripts/update_tap.sh in ilAYAli/Enyo.
class Enyo < Formula
  desc "UCI chess engine with NNUE evaluation"
  homepage "https://github.com/ilAYAli/Enyo"
  url "https://github.com/ilAYAli/Enyo/releases/download/12ff196/enyo-12ff196-macos-apple-m1.tar.gz"
  version "2026.12.13.2147"
  sha256 "04d88691f4ffc169e013f3c19993a65e82cd6dd9a66329ee47ebb67168779c84"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "enyo-12ff196-macos-apple-m1" => "enyo"
  end

  test do
    assert_match "Nodes searched", shell_output("#{bin}/enyo bench")
  end
end
