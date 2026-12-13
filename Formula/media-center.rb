class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.5.0/media-center_0.5.0_darwin_arm64.tar.gz"
      sha256 "c5c13da08f5ca93a0a960844240e24c208fbad5f5bd44ff5d5c5494387c4bbcf"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.5.0/media-center_0.5.0_darwin_amd64.tar.gz"
      sha256 "982a03edb0340ab18193da15f266edf238a369d7ed72dc2ed1c27222bff8230f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.5.0/media-center_0.5.0_linux_arm64.tar.gz"
      sha256 "49410136b5723cca97460fa56c4ddc71a7fad2972c78b10f4caf2f53a5683942"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.5.0/media-center_0.5.0_linux_amd64.tar.gz"
      sha256 "d2ad825d34275447a4dbf06c187a63153a0e0b77d11c716883099944050d7759"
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
