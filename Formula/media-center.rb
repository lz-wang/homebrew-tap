class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.6.2"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.2/media-center_0.6.2_darwin_arm64.tar.gz"
      sha256 "e0884c3327affcd1ac2f8f0630986c558b2da3451399047d540e3b477843f406"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.2/media-center_0.6.2_darwin_amd64.tar.gz"
      sha256 "b62e54ac98e0a840b93bb011d553c6e0592ddcfb16daf38d6a78e0a9012487ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.2/media-center_0.6.2_linux_arm64.tar.gz"
      sha256 "81f51bbb089a77f37febcf8d420689a5fc840538aa702c34774c876d8de7994f"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.2/media-center_0.6.2_linux_amd64.tar.gz"
      sha256 "ef623fabfba9c77968295258fa40165a4ac9afb7a6bfc735b4a74f8422fb0879"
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
