# typed: false
# frozen_string_literal: true

class SkilLock < Formula
  desc "Pin approved AI Skill behavior and block unapproved drift in CI"
  homepage "https://github.com/skills-lock/skil-lock"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.2/skil-lock_0.2.2_darwin_arm64.tar.gz"
      sha256 "93db1a79a9c8742a6c3b993dfdc52d2b8626bd6a64024f878240bb30240da1d5"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.2/skil-lock_0.2.2_darwin_amd64.tar.gz"
      sha256 "d1688bc3ac91c40dffdaa43350bf10d9aa6ef4b65d61dee9adb35b891b2887ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.2/skil-lock_0.2.2_linux_arm64.tar.gz"
      sha256 "9b3a0db09c4b6f2eb11d16a1a7c74f21c422a8e5ca86bc7b7870795457f6b125"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.2/skil-lock_0.2.2_linux_amd64.tar.gz"
      sha256 "67a1bcc9416123193418a4bcf7c5767c6fdb8cbc12e4f6a9e9ff4c6d5484ab71"
    end
  end

  def install
    bin.install "skil-lock"
  end

  test do
    assert_match "skil-lock", shell_output("#{bin}/skil-lock version")
  end
end
