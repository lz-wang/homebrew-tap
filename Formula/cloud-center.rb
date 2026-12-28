class CloudCenter < Formula
  desc "Monitor homelab nodes and run tasks"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.4"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.4/cloud-center_0.4_darwin_arm64.tar.gz"
      sha256 "0d6499a5f0e6761937d3223fb11bcfe1c11b30a055f9135c823fb8a3c2da1493"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.4/cloud-center_0.4_darwin_amd64.tar.gz"
      sha256 "c4bd2faf9a8c1277673f3b8e5834625eb3a4c3a46d24541be4de6bbaa648839d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.4/cloud-center_0.4_linux_arm64.tar.gz"
      sha256 "8a307df6005cbfeef6932a4e227449ad70ad2664a02bf525712c3fddab9ce3d9"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.4/cloud-center_0.4_linux_amd64.tar.gz"
      sha256 "4fa1407678e1c2bda94afd08bb77e23ef2bb5fc1ec6dbfa5ea41dd6a7eea284d"
    end
  end

  def install
    bin.install "cloud-center"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cloud-center --version").strip
  end
end
