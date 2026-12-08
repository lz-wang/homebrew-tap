class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.0/m2h_0.31.0_darwin_arm64.tar.gz"
      sha256 "a2e1f96aa60cc299460e61a8351dc9065f1ef19cafd0eb2f85743433d5b17e66"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.0/m2h_0.31.0_darwin_amd64.tar.gz"
      sha256 "47c53e080db273baf0af1d0f562a3b0043718fcc9a12704bad6b109e619a7179"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.0/m2h_0.31.0_linux_arm64.tar.gz"
      sha256 "a501c892377d1d37f603ba94ab8d65e91330b70d196f539c37870fa7a63ac7d2"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.0/m2h_0.31.0_linux_amd64.tar.gz"
      sha256 "21040b0a847a07c44dbf5aa03cd80c7f1257ab1539d35ecfc104f1ec0aa21577"
    end
  end

  def install
    bin.install "m2h"
  end

  test do
    (testpath/"example.md").write "# m2h\n"
    system bin/"m2h", "export", "example.md"
    assert_path_exists testpath/"example.html"
    assert_match "<h1", (testpath/"example.html").read
  end
end
