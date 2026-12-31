class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.36.0/m2h_0.36.0_darwin_arm64.tar.gz"
      sha256 "fe290daa44a90cb583ec24751963a687f308ce86c7e5057ef8016aad48fa0ee0"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.36.0/m2h_0.36.0_darwin_amd64.tar.gz"
      sha256 "2c333f5d733c2364088a016a246a0e4772c468cf13a5d2becfd450526596d4a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.36.0/m2h_0.36.0_linux_arm64.tar.gz"
      sha256 "45f47f0e34344b09b54f7cc45fe0087abad0b95a6bc7763c41813645fffa72c6"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.36.0/m2h_0.36.0_linux_amd64.tar.gz"
      sha256 "77633ea76504bbe1d608c246fe18f4e2957cb5875670e39cfd4cc82c6751f3c6"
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
