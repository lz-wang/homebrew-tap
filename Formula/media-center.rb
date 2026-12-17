class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.6.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.1/media-center_0.6.1_darwin_arm64.tar.gz"
      sha256 "be2fe365ce45fea9b814ccd7bdd2cb7eca1091a13a9645ce1a8956317cfa6f33"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.1/media-center_0.6.1_darwin_amd64.tar.gz"
      sha256 "55e705626623e24d92485392d1e10166c1881b66039e31e48ccb6e175286a710"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.1/media-center_0.6.1_linux_arm64.tar.gz"
      sha256 "aa540212996a73b78ad312fc3f795a7a0e9846856b238cb85e81db7eceb01550"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.6.1/media-center_0.6.1_linux_amd64.tar.gz"
      sha256 "36c4b6344e380b8f438e303bcf077af579262cfea6cc3140ac964d03d82398e6"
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
