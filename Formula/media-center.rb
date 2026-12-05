class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.1/media-center_0.3.1_darwin_arm64.tar.gz"
      sha256 "4db590418ca6272a89de1c7680cf6544416f7192e4cb217081e0ea5b9306b2ee"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.1/media-center_0.3.1_darwin_amd64.tar.gz"
      sha256 "3e988b8ddcfd1cb220fe89087d0478acfb711644a285040272704e5f79e28198"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.1/media-center_0.3.1_linux_arm64.tar.gz"
      sha256 "531d3ce3cd1d98ce30917eede25060a4fa554f3d1b3d31ed4781a381d1027e9c"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.1/media-center_0.3.1_linux_amd64.tar.gz"
      sha256 "100645f3ac546fee92552d531b4d620b3025739956fd238a660281e95a3f2a32"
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
