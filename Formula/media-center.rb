class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.1/media-center_0.2.1_darwin_arm64.tar.gz"
      sha256 "2faf60a6bbca44cfab94b68c641c616bc06df9dfc694896993da2f7570d9d936"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.1/media-center_0.2.1_darwin_amd64.tar.gz"
      sha256 "24d89df177f17260e37b9699a6d3c2e0e7f1f1a773355a29cdfb5e2bd2f2f6a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.1/media-center_0.2.1_linux_arm64.tar.gz"
      sha256 "4583e9583e710a8f8fc9307144837588e58cf2b9ff47918a4ca2fae62fd4b46f"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.1/media-center_0.2.1_linux_amd64.tar.gz"
      sha256 "94100e9f04f151d7e1732e84a3c26423b6a6ece6571791e04542b1a014776c4f"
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
