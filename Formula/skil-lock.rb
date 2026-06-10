# typed: false
# frozen_string_literal: true

class SkilLock < Formula
  desc "Pin approved AI Skill behavior and block unapproved drift in CI"
  homepage "https://github.com/skills-lock/skil-lock"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.1/skil-lock_0.2.1_darwin_arm64.tar.gz"
      sha256 "6f48dfecb2bfaf1973bd75ce6c2bba93727a084a6be3c4aa3e228a713785b81b"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.1/skil-lock_0.2.1_darwin_amd64.tar.gz"
      sha256 "13df9365cf14c9e3d6264008132fd4f304259b2c5a43caba34176c4b652b7756"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.1/skil-lock_0.2.1_linux_arm64.tar.gz"
      sha256 "b238fef4f18215c9c35095610931b96b07c64ead242a77dd38d3f88fc24bb13c"
    else
      url "https://github.com/skills-lock/skil-lock/releases/download/v0.2.1/skil-lock_0.2.1_linux_amd64.tar.gz"
      sha256 "fce81a4e3a355eef89e81fd874b45ed98ccd60da3cd94352234dbe203ca22e6d"
    end
  end

  def install
    bin.install "skil-lock"
  end

  test do
    assert_match "skil-lock", shell_output("#{bin}/skil-lock version")
  end
end
