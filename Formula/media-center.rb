class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.1/media-center_0.4.1_darwin_arm64.tar.gz"
      sha256 "aef4e02e41a895591f0cebe4399144614aacc8eabea9eb0afafea45cfb78c3ac"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.1/media-center_0.4.1_darwin_amd64.tar.gz"
      sha256 "d0f350ed9ef829d1b054795bebd7402bfaeebcb43f6008dcabb0383e20d63ada"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.1/media-center_0.4.1_linux_arm64.tar.gz"
      sha256 "597f98e6027f4541337a3429eb5bb2c740e8b83e8c9b2904924d8e26b2d224e7"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.1/media-center_0.4.1_linux_amd64.tar.gz"
      sha256 "db0846cd45a8940a9c5ddf22d8406e29ce73b4906651b78e1ca6b63177530d6a"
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
