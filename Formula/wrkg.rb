# typed: false
# frozen_string_literal: true

class Wrkg < Formula
  desc "Read-only SRE incident triage workbench for your terminal"
  homepage "https://github.com/jpenagg/wreckage"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.2/wreckage_0.1.2_darwin_arm64.tar.gz"
      sha256 "c4972e4779c6687102549fddb1cf0a6ed52cbce54dfe21e77feca1ed9d54f37d"
    else
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.2/wreckage_0.1.2_darwin_amd64.tar.gz"
      sha256 "17e0b0cd6876f6e0b3207cbbe9b2850a59a370976be8ef0e05536c78347d24d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.2/wreckage_0.1.2_linux_arm64.tar.gz"
      sha256 "e1de070d0432e1b97e5b81d1cac0da8d09e064758377d7bf83fa2692b5522913"
    else
      url "https://github.com/jpenagg/wreckage/releases/download/v0.1.2/wreckage_0.1.2_linux_amd64.tar.gz"
      sha256 "8f7e391cb6b19a5927255d37eff665b861abd9d42f564ee1807e99155a4ea3ce"
    end
  end

  def install
    bin.install "wrkg"
  end

  test do
    assert_match "wrkg (wreckage)", shell_output("#{bin}/wrkg --version")
  end
end
