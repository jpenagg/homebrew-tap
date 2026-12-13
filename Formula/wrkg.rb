# typed: false
# frozen_string_literal: true

class Wrkg < Formula
  desc "Read-only SRE incident triage workbench for your terminal"
  homepage "https://github.com/jpenagg/wreckage"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.0/wreckage_0.1.0_darwin_arm64.tar.gz"
      sha256 "3e96db41fcd43e328b2d17aa062e40d32e7c754a9939466dc8aa9c7fd1dd351e"
    else
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.0/wreckage_0.1.0_darwin_amd64.tar.gz"
      sha256 "c6a51b5e0c59bdecf17de4cf983f7ed8c901bfe572fce9d60e98af828e8324cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.0/wreckage_0.1.0_linux_arm64.tar.gz"
      sha256 "36d787763b7111ae997216d54695db3720ce83b7dd24724c90d07b106072ab17"
    else
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.0/wreckage_0.1.0_linux_amd64.tar.gz"
      sha256 "23504ed98979ae1a1509508ae19c6a9ee6e060148c235ccab0c5e0557df35829"
    end
  end

  def install
    bin.install "wrkg"
  end

  test do
    assert_match "wrkg (wreckage)", shell_output("#{bin}/wrkg --version")
  end
end
