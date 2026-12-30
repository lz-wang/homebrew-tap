class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.1/m2h_0.34.1_darwin_arm64.tar.gz"
      sha256 "cb71625b08b08a0a7af253909a5d3e4279767f0e316d774768267a4073efd40b"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.1/m2h_0.34.1_darwin_amd64.tar.gz"
      sha256 "5c6ce37e9c562d2a72fe4988d739b776baab276280fb405d3f233d0b5107dafe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.1/m2h_0.34.1_linux_arm64.tar.gz"
      sha256 "9f55fa97d1f58dc1bbf29176dc45b139374b59b1437c9e7da9719c1e3e791b65"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.1/m2h_0.34.1_linux_amd64.tar.gz"
      sha256 "fada0e626e8cefb39d3ac0a83f2e7fe359b395516de51681a7f62a868ce2d6bf"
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
