class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.0/m2h_0.35.0_darwin_arm64.tar.gz"
      sha256 "bd0158ea1a66d9d2b5ddbac71d603810762f713c112893de331d11cb643cf3e6"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.0/m2h_0.35.0_darwin_amd64.tar.gz"
      sha256 "3340e9eeda40379c39f4d6fab916cd5db5d6fc61a90d0ad2dd601eb26566abd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.0/m2h_0.35.0_linux_arm64.tar.gz"
      sha256 "22d89fcd69cae850461c8ef0a1520757f91cb122af88a79c88925f73abff9aa4"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.35.0/m2h_0.35.0_linux_amd64.tar.gz"
      sha256 "751295d768bd8c3527d3c3b0bffc98cd1bdafa419daa19590e5b03f708829afc"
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
