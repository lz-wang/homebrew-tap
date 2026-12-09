class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.1/m2h_0.31.1_darwin_arm64.tar.gz"
      sha256 "d772b47cccaeab1464740570607f8b8ead568fe8073b543b1d07cd42bcb42fbd"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.1/m2h_0.31.1_darwin_amd64.tar.gz"
      sha256 "c86e185a2095d300834a346289f51d4bc70420b98496fe460b04d4c7e7b0c271"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.1/m2h_0.31.1_linux_arm64.tar.gz"
      sha256 "d1baf4f9f605fc47f85cbe2a6097d1636e25fc4510ef95c96a1a5df291973c4f"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.31.1/m2h_0.31.1_linux_amd64.tar.gz"
      sha256 "b34b87a248d7af15fc2334dec4c2dc1be1ca7847fa1a3d09191ac3d75787171e"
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
