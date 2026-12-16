class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.0/media-center_0.6.0_darwin_arm64.tar.gz"
      sha256 "f7610ee9f57b0eb3eda2ececc54fc3f8e9b7770585a2ee2468e906ff1e3b65ee"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.0/media-center_0.6.0_darwin_amd64.tar.gz"
      sha256 "c29e68fa818f6f6accee769c04e1df07727a5225e042fadfd392a0225d168e81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.0/media-center_0.6.0_linux_arm64.tar.gz"
      sha256 "1c91baeb927073e69df430636a0bbc29f92c0ee3c681b548babae2e04f0011f6"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.0/media-center_0.6.0_linux_amd64.tar.gz"
      sha256 "123e51d6112894d2b6403794e9ae665dc6df94e6f1790382a3336b2785ec54bc"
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
