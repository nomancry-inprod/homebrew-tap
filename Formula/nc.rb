# Homebrew formula for NC. Update with tools/update_packaging.py, then copy to
# nomancry-inprod/homebrew-tap as Formula/nc.rb.
class Nc < Formula
  desc "Systems language compiler with capability checks, contracts, and C99 codegen"
  homepage "https://nomancry-inprod.github.io/nomancry/"
  version "0.0.43"
  license "MIT"

  on_macos do
    url "https://github.com/nomancry-inprod/nomancry/archive/refs/tags/v#{version}.tar.gz"
    sha256 "804dcd318300ba399f32daa559c175628f0d00aace9a4c44cade9c933490b962"
    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-arm64.tar.gz"
      sha256 "2f65cb2b5163e822a18b2c445ea659a27663ca3f2d0ad11f563c1ca6c5ef851c"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-x86_64.tar.gz"
      sha256 "ff8c0b7bdd8851f0fe8f7126feb1e20e1e0f2e31a80ac06535faaff753cdc4bf"
    end
  end

  def install
    if OS.mac?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "nc"
    end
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
