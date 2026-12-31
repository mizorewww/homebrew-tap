class Course2md < Formula
  desc "Turn course videos (YouTube/Bilibili/local) into illustrated markdown/HTML notes"
  homepage "https://github.com/mizorewww/course2md"
  version "3.0.5"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"
  depends_on "aria2"

  resource "third_party_licenses" do
    url "https://github.com/mizorewww/course2md/releases/download/v3.0.5/course2md-third-party-licenses.txt"
    sha256 "3da2f36b10e05b345af91d87bceeac1d19f2100eec405434a8bcea9d577f044b"
  end

  on_macos do
    on_arm do
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.5/course2md-macos-arm64"
      sha256 "2c36d51af35c35a6fde184fd85f8911f48b4418f43cc661d4b5e0604c0cc6ca7"

      resource "mlx_metallib" do
        url "https://github.com/mizorewww/course2md/releases/download/v3.0.5/mlx-macos-arm64.metallib"
        sha256 "24d4cfcd3ca8b15ead691e46219f35adabbea64c9f8de4eae9bf293fd8d5eb7b"
      end
    end

    on_intel do
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.5/course2md-macos-x86_64"
      sha256 "629e99cd01231adf6b9dadf03f2ec0dc201bb32bbdf5c98587b41ab8c1cc4ceb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.5/course2md-linux-x86_64"
      sha256 "f81a3b9fef80bd54c32b45aaf544b48f3e3755cfea7235a544b3a9bf3f04908c"
    else
      url "https://github.com/mizorewww/course2md/releases/download/v3.0.5/course2md-linux-aarch64"
      sha256 "76c0f4d31493017a369d29fb0dc6d487e8cedec3414a2c31b1d3c9230f1eb8bc"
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
