class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.9.0/media-center_0.9.0_darwin_arm64.tar.gz"
      sha256 "5dca6d9180ef700c3a7f12c521c11240ef362a297b81eda40ce80591104eacb7"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.9.0/media-center_0.9.0_darwin_amd64.tar.gz"
      sha256 "1ab6af406dd128122041b927ad2a99f0d332bdc4771e3837fadfe1916cadf992"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.9.0/media-center_0.9.0_linux_arm64.tar.gz"
      sha256 "79727c33222a31883ac8320e3823ecbaa864cfcf327d0896e1f97e8dd1fb01eb"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.9.0/media-center_0.9.0_linux_amd64.tar.gz"
      sha256 "f49217b91ab4dab1c607be9f31bb1efd80aac3a12a6615dd124e015f48786c1d"
    end
  end

  def install
    bin.install "media-center"
  end

  test do
    cp bin/"media-center", testpath/"media-center"
    assert_match version.to_s, shell_output("./media-center version")
  end
end
