class M2h < Formula
  desc "Convert and preview Markdown"
  homepage "https://github.com/lz-wang/m2h"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.0/m2h_0.32.0_darwin_arm64.tar.gz"
      sha256 "f2a304d979bf42dd94a697149c26b58b82f5653e03931b52747f9bb30a874ec2"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.0/m2h_0.32.0_darwin_amd64.tar.gz"
      sha256 "6ed93642a4430e7aaa9757b8751de0119025ef040ba586457109fcbb300a3360"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.0/m2h_0.32.0_linux_arm64.tar.gz"
      sha256 "5a70f84d7bdaaf8bb4cbfe321a06ae517d0ea8fda69b06a72798a31ba4876341"
    end

    on_intel do
      url "https://github.com/lz-wang/m2h/releases/download/v0.32.0/m2h_0.32.0_linux_amd64.tar.gz"
      sha256 "f90e904ae8958f66eff7e78e0770f41c4e43b6819077ffb053a499fe2ee3d831"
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
