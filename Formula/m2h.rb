class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.30.2/m2h_0.30.2_darwin_arm64.tar.gz"
      sha256 "640154a6e837c083f21be82bac5d1138316b8630230a75d347e485fffcd96cdb"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.30.2/m2h_0.30.2_darwin_amd64.tar.gz"
      sha256 "eb471dd339d048938b1d26889d9ddcca220bfd7ca36c06d47253bacb89e822ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.30.2/m2h_0.30.2_linux_arm64.tar.gz"
      sha256 "5715618a4a6ecacb05f7ca643cc9ffb292ff8a096948aa8f85684c0b73ef092f"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.30.2/m2h_0.30.2_linux_amd64.tar.gz"
      sha256 "24a6d30752afe64c2f8c5f90e84532eeb34557d5a52b70850a594f9c1f4ba667"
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
