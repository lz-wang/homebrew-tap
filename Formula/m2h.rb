class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_darwin_arm64.tar.gz"
      sha256 "8d1ecd7e6325d48c61e400d89b825be547b3e663e6e75a55d3b3500174a43a6e"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_darwin_amd64.tar.gz"
      sha256 "59cc43637cd6c5fa8f8acee2b7c4f691fefd797866809c08ac0ec882ae66e0fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_linux_arm64.tar.gz"
      sha256 "3bfcb2ffe9c9cb770d1b8b42633f4c79a1d162f22acd585ebf07f636a1062d27"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.37.0/m2h_0.37.0_linux_amd64.tar.gz"
      sha256 "7d704c025414bf4f5dca5af85c0cb24229eccdae4023ff9eef4fb07853a49d00"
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
