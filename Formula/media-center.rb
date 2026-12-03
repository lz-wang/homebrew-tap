class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.0/media-center_0.3.0_darwin_arm64.tar.gz"
      sha256 "53bdefcf784348f287409d42b418f7dcf9db11dc0caf7fc7746cbffa11e4c3cd"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.0/media-center_0.3.0_darwin_amd64.tar.gz"
      sha256 "bb7a68ffd28e966ccd94849b38c858ee23a1bfe1a14c2554f8be2c21f0061be3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.0/media-center_0.3.0_linux_arm64.tar.gz"
      sha256 "bccfb6b0af7595f1b373e39c4a195957b46d596b135c245fe21e403afef80702"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.0/media-center_0.3.0_linux_amd64.tar.gz"
      sha256 "7e14f65138179e45ac58b306c9b4b5b03bbbac31854b0c11c12be2b591b171dc"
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
