# Homebrew formula for NC. Update with tools/update_packaging.py, then copy to
# nomancry-inprod/homebrew-tap as Formula/nc.rb.
class Nc < Formula
  desc "Systems language compiler with capability checks, contracts, and C99 codegen"
  homepage "https://nomancry-inprod.github.io/nomancry/"
  version "4.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/nomancry-inprod/nomancry/archive/refs/tags/v#{version}.tar.gz"
    sha256 "16013458580cbdd0821ecd357a82b85657c7efb60d5b080e71e54fcdc3da34b9"
    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-arm64.tar.gz"
      sha256 "80fa019afbc9dc2c645862d7156f0f838963d66d83d128f24e233cfca64d43b3"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-x86_64.tar.gz"
      sha256 "e93d1be9eebb8a150ae00bc78c2ac0aa6ace02d3c57186ffd17ebc5598086d56"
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
