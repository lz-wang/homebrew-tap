class CloudCenter < Formula
  desc "Monitor homelab nodes and run tasks"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.6"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.6/cloud-center_0.6_darwin_arm64.tar.gz"
      sha256 "e2c9f86c98b13900fc4d9927be100737ae3a8d0c9cfa0969ced94c8a41ea1d12"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.6/cloud-center_0.6_darwin_amd64.tar.gz"
      sha256 "3c93ceda657dc734f28657efef2d0c1e328551c908da9458c5cf1f5e77298d70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.6/cloud-center_0.6_linux_arm64.tar.gz"
      sha256 "83dea3de149e3b44fe86cbe338b45657415733c35ecb3a852c216a56fcce1407"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.6/cloud-center_0.6_linux_amd64.tar.gz"
      sha256 "84a306a855a70a0ab6437e028150cfa2b62249fb1bfe45d636bd8129c8460214"
    end
  end

  def install
    bin.install "cloud-center"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cloud-center --version").strip
  end
end
