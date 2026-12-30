class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.8.2"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.2/media-center_0.8.2_darwin_arm64.tar.gz"
      sha256 "c7938e8fe5b474814488c0c5c69a8158716f4af5a84bdcfeb562d626a07b5c2f"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.2/media-center_0.8.2_darwin_amd64.tar.gz"
      sha256 "93ed805ccb78b77444c171c6afd79f8290b7bc6f657aa3212ec99ea1d49463e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.2/media-center_0.8.2_linux_arm64.tar.gz"
      sha256 "81a171bc79e8a7208816cd6f4bd7f671516f71a6ffe3d17e079f95b1140fd2b7"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.2/media-center_0.8.2_linux_amd64.tar.gz"
      sha256 "8c40071a658b91e326d1f1e6648090dc3a5fec9dab5964536bf9556b4c626040"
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
