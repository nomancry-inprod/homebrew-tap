# Homebrew formula for NC. Update with tools/update_packaging.py, then copy to
# nomancry-inprod/homebrew-tap as Formula/nc.rb.
class Nc < Formula
  desc "Systems language compiler with capability checks, contracts, and C99 codegen"
  homepage "https://nomancry-inprod.github.io/nomancry/"
  version "0.0.41"
  license "MIT"

  on_macos do
    url "https://github.com/nomancry-inprod/nomancry/archive/refs/tags/v#{version}.tar.gz"
    sha256 "5ac711afacd8170bfd45ff61851b9bec83f7672a24ff307036d27e1069c25cf2"
    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-arm64.tar.gz"
      sha256 "96d5e14aacf5d4240bb737241e593e447b917fa938a59bc9569dd1feb2a41137"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-x86_64.tar.gz"
      sha256 "80c13a9b22b570a30009dcc8940e5c6ce83156582df2e71a1ea617110adfdf3f"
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
    assert_predicate bin/"nc", :executable?
    shell_output("#{bin}/nc --version")
  end
end
