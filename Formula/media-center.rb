class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.10.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.1/media-center_0.10.1_darwin_arm64.tar.gz"
      sha256 "658bfbd497078a6e8c8d8a911fcc5842ab69655e89942fadcf6f2b4e59b00e16"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.1/media-center_0.10.1_darwin_amd64.tar.gz"
      sha256 "f84791fb1bf885ff7a8ac5be1e382b61da2ace183058fa33923009070224dc17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.1/media-center_0.10.1_linux_arm64.tar.gz"
      sha256 "f249255a3ec3691214251484958c00ed7d981cf5a2793c2c38f73e8fa4f0e8db"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.1/media-center_0.10.1_linux_amd64.tar.gz"
      sha256 "fb3a7654403d5874af27700fbe3c229ff344520dbb86b773859f9558be048330"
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
