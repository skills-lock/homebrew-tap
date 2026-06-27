# typed: false
# frozen_string_literal: true

class SkilLock < Formula
  desc "Pin approved AI Skill behavior and block unapproved drift in CI"
  homepage "https://github.com/skills-lock/skil-lock"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.3/skil-lock_0.2.3_darwin_arm64.tar.gz"
      sha256 "79af6f4338d79a806e61f2f8a2112732e611535db2c5ba0fb20d5e84edc11d1c"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.3/skil-lock_0.2.3_darwin_amd64.tar.gz"
      sha256 "0605677e5bd9ca4c4416d5f8e9f5a41d1f50fea318825c727d1c1275749a53f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.3/skil-lock_0.2.3_linux_arm64.tar.gz"
      sha256 "1a4063bccc6a8a2e31314e9844cff7ebc79edaaf938b3a07d7ae1a4f589977a3"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.3/skil-lock_0.2.3_linux_amd64.tar.gz"
      sha256 "2b1581f54350d8e9513e835d75a8335aa31f391831152f97e655a5d4e1209e3d"
    end
  end

  def install
    bin.install "skil-lock"
  end

  test do
    assert_match "skil-lock", shell_output("#{bin}/skil-lock version")
  end
end
