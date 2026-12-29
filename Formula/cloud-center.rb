class CloudCenter < Formula
  desc "Monitor homelab nodes and run tasks"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.5"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.5/cloud-center_0.5_darwin_arm64.tar.gz"
      sha256 "013e74f463b4ec057a251fd3e5d24d5cfe9e1a12f65800b7a58ca801f5ce9aeb"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.5/cloud-center_0.5_darwin_amd64.tar.gz"
      sha256 "e3c7cbcae32b3b801b7830f746d7627672acddb80f5212792fcb66f5f7b98e12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.5/cloud-center_0.5_linux_arm64.tar.gz"
      sha256 "7a48cfcd0b9055b68402883b5897801ceb958472288fe91a71fabdc11c355603"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.5/cloud-center_0.5_linux_amd64.tar.gz"
      sha256 "246ac9102466a39ffcdce836a8f01aff856baf5fecb50d0aa4e75bf95ebe7419"
    end
  end

  def install
    bin.install "cloud-center"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cloud-center --version").strip
  end
end
