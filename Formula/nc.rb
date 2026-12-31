# Homebrew formula for NC. Update with tools/update_packaging.py, then copy to
# nomancry-inprod/homebrew-tap as Formula/nc.rb.
class Nc < Formula
  desc "Systems language compiler with capability checks, contracts, and C99 codegen"
  homepage "https://nomancry-inprod.github.io/nomancry/"
  version "0.0.44"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-macos-arm64.tar.gz"
      sha256 "fc6baf8110929e0aafb3c04c19e33a9364705379627c98ee47b4a326480acc6f"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-macos-x86_64.tar.gz"
      sha256 "cb37b56478572e751db12c63537345f8d3b6bf1433131e8a152c4e9661d32765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-arm64.tar.gz"
      sha256 "86d6c5803d2668d9e394104604828f388e339d4b3715d95753f4cd391ce9d6f9"
    end

    on_intel do
      url "https://github.com/nomancry-inprod/nomancry/releases/download/v#{version}/nc-linux-x86_64.tar.gz"
      sha256 "8adde39311c3ddd69748a76285d451dfc4512147293e4664650be9515cb688a7"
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
