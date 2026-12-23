class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.7.0/media-center_0.7.0_darwin_arm64.tar.gz"
      sha256 "e250b659857cdf94e45929c2e11d1a182ecc6c3fba1d6a79d6d144d2461264dd"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.7.0/media-center_0.7.0_darwin_amd64.tar.gz"
      sha256 "9a6637fb9d624987132600985751b065204cce252d40ac7b4c36356511c7b5bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.7.0/media-center_0.7.0_linux_arm64.tar.gz"
      sha256 "d4f17572934a08bbc3c29bdf4630da18482db1ee20ac52111343befd24bad259"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.7.0/media-center_0.7.0_linux_amd64.tar.gz"
      sha256 "4ec10a5529432742822f6992921ace84c1538fa6469b521196ac9430ca5a9ec4"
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
