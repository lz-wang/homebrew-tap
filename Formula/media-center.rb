class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.2/media-center_0.3.2_darwin_arm64.tar.gz"
      sha256 "285f3ee1c749384b004a5e41cfb1bc110f01aad9b7c76466ffebe8162f21f233"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.2/media-center_0.3.2_darwin_amd64.tar.gz"
      sha256 "fc7adefa4132d3fef592e0ef28f606632871bfb04ea227cf55b3b311a9d8c4d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.2/media-center_0.3.2_linux_arm64.tar.gz"
      sha256 "20bb487e390e09d0e17656ccd70a301c3778c7b62a2da97f6cf65ed126ce5cb2"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.2/media-center_0.3.2_linux_amd64.tar.gz"
      sha256 "19861e6a2bb383b6bfc94d7b61299348619ee94b95936bfab359917b55e13c93"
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
