class Course2md < Formula
  desc "Turn course videos (YouTube/Bilibili/local) into illustrated markdown/HTML notes"
  homepage "https://github.com/mizorewww/course2md"
  version "3.0.4"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"
  depends_on "aria2"

  resource "third_party_licenses" do
    url "https://github.com/mizorewww/course2md/releases/download/v3.0.4/course2md-third-party-licenses.txt"
    sha256 "511799e32cff76fc88c02dcf1077b9004f5d8e90f298b171ede3ac909178eb77"
  end

  on_macos do
    on_arm do
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.4/course2md-macos-arm64"
      sha256 "93aec72ca35caeb73153f55a5903b30bfaed3fa4defadb05f47d0fdf6ba24751"

      resource "mlx_metallib" do
        url "https://github.com/mizorewww/course2md/releases/download/v3.0.4/mlx-macos-arm64.metallib"
        sha256 "24d4cfcd3ca8b15ead691e46219f35adabbea64c9f8de4eae9bf293fd8d5eb7b"
      end
    end

    on_intel do
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.4/course2md-macos-x86_64"
      sha256 "716c9bcd43f1949b500c77c644f8630cc865be4482de4eb5ec21cb8882ce2d2e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.4/course2md-linux-x86_64"
      sha256 "d523e54b8bc5c4c100152ac414b94adbd30651a702e3827195cb55403c3dbbc5"
    else
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.4/course2md-linux-aarch64"
      sha256 "e6298ba46fc84e34aca95895d6db9ce2fa84fcd3cc901c3b7e98a4b03d160ba3"
    end
  end

  def install
    binary = Dir["course2md-*"].first
    bin.install binary => "course2md"
    resource("third_party_licenses").stage { doc.install "course2md-third-party-licenses.txt" => "THIRD-PARTY-LICENSES.txt" }
    # MLX Metal kernels：CoreML 推理需要与二进制同目录（macOS arm64）
    if OS.mac? && Hardware::CPU.arm?
      resource("mlx_metallib").stage { bin.install "mlx-macos-arm64.metallib" => "mlx.metallib" }
    end
  end

  def caveats
    on_macos do
      on_arm do
        <<~EOS
          Apple Silicon builds include native speech recognition.
          Models download on first use and load from the local cache afterwards.
        EOS
      end
    end
  end

  test do
    assert_match "course2md #{version}", shell_output("#{bin}/course2md --version")
  end
end
