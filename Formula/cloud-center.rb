class CloudCenter < Formula
  desc "Monitor homelab nodes and run tasks"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.3"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.3/cloud-center_0.3_darwin_arm64.tar.gz"
      sha256 "c31ba2545464c28691880678203bcac8e8ee5505b34567a4a0e5f01e12fcfcba"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.3/cloud-center_0.3_darwin_amd64.tar.gz"
      sha256 "b8e1a67e13b0c390bb6fbc31e7ade2561c0929fa2aab2372197cbba47a64c740"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.3/cloud-center_0.3_linux_arm64.tar.gz"
      sha256 "7d86cd3b034dc0710ab7aa2cec86bb32787faaf91d62780684af989cb904b023"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.3/cloud-center_0.3_linux_amd64.tar.gz"
      sha256 "721237d4556e4dff5795650020f91728deed4c2811df7e874621c61765423c53"
    end
  end

  def install
    bin.install "cloud-center"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cloud-center --version").strip
  end
end
