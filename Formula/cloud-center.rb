class CloudCenter < Formula
  desc "Monitor homelab nodes and run tasks"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.2"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.2/cloud-center_0.2_darwin_arm64.tar.gz"
      sha256 "0b53742447946905a20071cb352519ca886619920e04dea88e820cd86730dc3f"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.2/cloud-center_0.2_darwin_amd64.tar.gz"
      sha256 "be89f694eb7eb260e4d4e4fcefcd20f924e23a7b30b10cccfd3ad60b26451734"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.2/cloud-center_0.2_linux_arm64.tar.gz"
      sha256 "2f6f088d7a9046254926e4e99af9d91d9327e31894c81627f8452bd7a9dc40c9"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.2/cloud-center_0.2_linux_amd64.tar.gz"
      sha256 "91f79446272666d7c3be2f87396425e63180e1584de15f09489224bee2f65ba3"
    end
  end

  def install
    bin.install "cloud-center"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cloud-center --version").strip
  end
end
