class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.1/m2h_0.35.1_darwin_arm64.tar.gz"
      sha256 "95c8ac5021cab567d9981263774b4927e334eb5085bb9938035415b33310359e"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.1/m2h_0.35.1_darwin_amd64.tar.gz"
      sha256 "564474d974aa509e040abfe7c74038c20899bda13c20d61ff6072d71ca321825"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.1/m2h_0.35.1_linux_arm64.tar.gz"
      sha256 "3f3d4a4dc81649ba88ec799f3462bca5dab8f6f564c7d33b3cd7cc186c13cc75"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.1/m2h_0.35.1_linux_amd64.tar.gz"
      sha256 "8b732ef8c2dc9f170a134c3b6e20f58999dbd193a394ef82489904f47ff177b1"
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
