class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_darwin_arm64.tar.gz"
      sha256 "8adaac0e019b561fb645591568a790bb5b4a78e6ae714188d23daf87da9dd086"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_darwin_amd64.tar.gz"
      sha256 "f24f1bd6e99d574eec095fe9b29f88252105acbf7d54e7e5b2830502966dcb87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_linux_arm64.tar.gz"
      sha256 "f8e328d938bc77886a3e00189cc8a30bae2a3d1b9b43f684a27ceecbc23f0a8a"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_linux_amd64.tar.gz"
      sha256 "9ab3f2e6fad6214ea95b83291346dcd780d56ee374294ce9f566458321728806"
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
