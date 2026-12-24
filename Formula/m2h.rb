class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.2/m2h_0.32.2_darwin_arm64.tar.gz"
      sha256 "59418a5fc22d3844ac20cb1880958cf6a13d46a5c486ab81e653d09d1c5c899e"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.2/m2h_0.32.2_darwin_amd64.tar.gz"
      sha256 "4e321d055733b9cd6dcc9cb3633c3c9294bea0e605ab889ba70f71a7d705ad57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.2/m2h_0.32.2_linux_arm64.tar.gz"
      sha256 "79a22bcd9b47fb0b0f34f0256bb0f96ef60cec2344407dd5525659e93c16cfa5"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.2/m2h_0.32.2_linux_amd64.tar.gz"
      sha256 "021b4db3b9da6b992ac1f9197094aedc8fa9de087752208fb14dd83ef38653b8"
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
