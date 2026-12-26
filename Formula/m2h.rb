class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.3/m2h_0.32.3_darwin_arm64.tar.gz"
      sha256 "06486fb1831383229721f248213c9fdd5ac41c2ade508f88d5fb5a3451f4ceb7"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.3/m2h_0.32.3_darwin_amd64.tar.gz"
      sha256 "8a008d32490ca24a35a8abbe21dd35278d8cf42e7b9aebbac1b84f5273ac546a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.3/m2h_0.32.3_linux_arm64.tar.gz"
      sha256 "e4003b0290a5473c5c094dc18fa393e1468611d05e0c8c9caf2f74434098f06e"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.3/m2h_0.32.3_linux_amd64.tar.gz"
      sha256 "e798311a30b77690db5d6d72c2b636f8d3bbdf0990f1dafdf8e1d1c0f6221b54"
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
