class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.8.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.1/media-center_0.8.1_darwin_arm64.tar.gz"
      sha256 "02548b0c7aea3b90efcdab9c0400bff33047c3ce950ea43dcdfe9b9e7bde2c36"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.1/media-center_0.8.1_darwin_amd64.tar.gz"
      sha256 "ef351998e94afbb919433fe5ad1112e5742275a4580fad97031c14192ba52c4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.1/media-center_0.8.1_linux_arm64.tar.gz"
      sha256 "c022226a5b66fbfbc1ac26d184a1929107d0ff79947fdc80c84ecb16939f03d7"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.1/media-center_0.8.1_linux_amd64.tar.gz"
      sha256 "7a934f3594dcaefc4cb189a401577e766b76df7c55cb42246396446a49a175b4"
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
