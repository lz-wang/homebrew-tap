class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.1/m2h_0.32.1_darwin_arm64.tar.gz"
      sha256 "69418b59873807484af5e24ac3187dc717e7a33ccadc891415eb441e6981df31"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.1/m2h_0.32.1_darwin_amd64.tar.gz"
      sha256 "058f77a65f683846e5d1a19c89fbfed26709d173e3220eb6e1271202dfeb5ed7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.1/m2h_0.32.1_linux_arm64.tar.gz"
      sha256 "6e9e779157baef2725aa0a88377f6f573db9d3980b1c32cc2c90464733aa8d1a"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.1/m2h_0.32.1_linux_amd64.tar.gz"
      sha256 "a8334ab3c0f15e676f86126e277f5bb618c26453fb72efac971814ffeb04adcf"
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
