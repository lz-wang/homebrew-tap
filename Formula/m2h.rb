class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.33.0/m2h_0.33.0_darwin_arm64.tar.gz"
      sha256 "5cf5abfb74a40ec50170eeeebb9972c0bcf2c90460282d96a5eada182f94e8a1"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.33.0/m2h_0.33.0_darwin_amd64.tar.gz"
      sha256 "6bc2cd2fc640e776794cec09129a8b97d04eb4e3da12f6e12e38879173f4d184"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.33.0/m2h_0.33.0_linux_arm64.tar.gz"
      sha256 "034d248feab7aa31e18ad873f84ec728e661adaeaa88741877753b9e86aa839a"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.33.0/m2h_0.33.0_linux_amd64.tar.gz"
      sha256 "ff5b1ac69b63f1489bb0074ef04935777c7030b6e06e5ff6b25386695c393cd8"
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
