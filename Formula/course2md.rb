class Course2md < Formula
  desc "Turn course videos (YouTube/Bilibili/local) into illustrated markdown/HTML notes"
  homepage "https://github.com/mizorewww/course2md"
  version "3.0.3"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"
  depends_on "aria2"

  resource "third_party_licenses" do
    url "https://github.com/mizorewww/course2md/releases/download/v3.0.3/course2md-third-party-licenses.txt"
    sha256 "cf233e806109cacd3126a9ef093d35d7296a6ab8d4f88e689463ef1e05e5a7d7"
  end

  on_macos do
    on_arm do
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.3/course2md-macos-arm64"
      sha256 "31f7bf6df7c79d0358a114d57d803add69254d7d500c5b0d6e81ddc2b8f376f0"

      resource "mlx_metallib" do
        url "https://github.com/mizorewww/course2md/releases/download/v3.0.3/mlx-macos-arm64.metallib"
        sha256 "24d4cfcd3ca8b15ead691e46219f35adabbea64c9f8de4eae9bf293fd8d5eb7b"
      end
    end

    on_intel do
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.3/course2md-macos-x86_64"
      sha256 "f229b01dc06bb51204fb1c1db7b98dd4bc0ab1716564fa1b53fa1934e75b9b16"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.3/course2md-linux-x86_64"
      sha256 "cc62cfa8ac285e7d5b3368d78f3fef0f965e484df1ed0a10f0458c623f76c8b9"
    else
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.3/course2md-linux-aarch64"
      sha256 "4c905d1f59a2dbd86ff391ab63ce5137c2df00726a5d746a13184bc9ad0785f2"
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
