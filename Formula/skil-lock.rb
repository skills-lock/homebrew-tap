# typed: false
# frozen_string_literal: true

class SkilLock < Formula
  desc "Pin approved AI Skill behavior and block unapproved drift in CI"
  homepage "https://github.com/skills-lock/skil-lock"
  version "0.2.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.4/skil-lock_0.2.4_darwin_arm64.tar.gz"
      sha256 "6242c10ba19bb163958bc7c599ce6204e46f9cf082404e4df0a843a929f0c0f3"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.4/skil-lock_0.2.4_darwin_amd64.tar.gz"
      sha256 "4f3fd8b50055eaeebf378ee6d26406f88b280e31ddd8a2d02dd54705d64fc76a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.4/skil-lock_0.2.4_linux_arm64.tar.gz"
      sha256 "b71b6b4b6bd2d6a9051144a61df8201c4d2f51eec0cc9b1853bfd3928a7f6d38"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.4/skil-lock_0.2.4_linux_amd64.tar.gz"
      sha256 "71969fdacd9479cc65c9ffb5bd4810bb5a6f55c2ffef62d08222de777fa8ed5e"
    end
  end

  def install
    bin.install "skil-lock"
  end

  test do
    assert_match "skil-lock", shell_output("#{bin}/skil-lock version")
  end
end
