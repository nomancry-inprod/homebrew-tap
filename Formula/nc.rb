# Homebrew formula for NC. Update with tools/update_packaging.py, then copy to
# nomancry-inprod/homebrew-tap as Formula/nc.rb.
class Nc < Formula
  desc "Systems language compiler with capability checks, contracts, and C99 codegen"
  homepage "https://nomancry-inprod.github.io/nomancry/"
  version "0.0.45"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-macos-arm64.tar.gz"
      sha256 "e8cd91286a8be8dace5002465e36c801815fb44223aff39dfc291ed4780373b5"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-macos-x86_64.tar.gz"
      sha256 "49ef0e1b4f1c60394a54cff05976681f7e5403e844218564b77252b04c90c939"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-arm64.tar.gz"
      sha256 "c4ad71e6262629f9d5ee78c067dbfb82c32349753c4fb7c4daa977cdb7a6125e"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-x86_64.tar.gz"
      sha256 "962b5ae43ff408087f3f6d111e60579315bf4eac229c64e8de9f138f66409336"
    end
  end

  def install
    bin.install "nc"
  end

  def caveats
    <<~EOS
      `nc run` and `nc build` require a C99 compiler (for example,
      Xcode Command Line Tools on macOS, or `gcc`/`clang` on Linux).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nc --version")
  end
end
