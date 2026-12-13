# typed: false
# frozen_string_literal: true

class Wrkg < Formula
  desc "Read-only SRE incident triage workbench for your terminal"
  homepage "https://github.com/jpenagg/wreckage"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.1/wreckage_0.1.1_darwin_arm64.tar.gz"
      sha256 "a6f88bde421ade139c5c7d8bb1ee5b20fb9c42de49d113e5e483c472f3f79683"
    else
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.1/wreckage_0.1.1_darwin_amd64.tar.gz"
      sha256 "402ddd6050fdafc6b0b9684c58d3b65c737efa83c0d30e7f4ec29bbd99644cae"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.1/wreckage_0.1.1_linux_arm64.tar.gz"
      sha256 "cad8a3a6c756dd02c01f60151c47d8212132919398420bfa88ff56d9247d686c"
    else
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.1/wreckage_0.1.1_linux_amd64.tar.gz"
      sha256 "e5dc200b8c84c2bb67270afeade8468ef6a077806ac6a1dfa68cf56ded54e538"
    end
  end

  def install
    bin.install "wrkg"
  end

  test do
    assert_match "wrkg (wreckage)", shell_output("#{bin}/wrkg --version")
  end
end
