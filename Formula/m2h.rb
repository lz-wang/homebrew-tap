class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.0/m2h_0.34.0_darwin_arm64.tar.gz"
      sha256 "bced982e348fb73c716e3ebebeaf3356d7a46ff77bd75abd7fb0f213e0973d86"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.0/m2h_0.34.0_darwin_amd64.tar.gz"
      sha256 "1e296dfcad5eba20a40abd030069a4ed4a72bb14e60baa5bdc4335dce7dcda77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.0/m2h_0.34.0_linux_arm64.tar.gz"
      sha256 "f7ecfe737947cbc3150125407852203163ff0278635321f81ca1e16131d6591e"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.34.0/m2h_0.34.0_linux_amd64.tar.gz"
      sha256 "5e43d0d25e91d25130160ad2d3883aded3d36cbac0ef26878dc4620f5f8da491"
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
