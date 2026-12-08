class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.3/media-center_0.3.3_darwin_arm64.tar.gz"
      sha256 "1fe5431a3fef8f5d6ab62c0083038d0a6774e85fff50d09524652dd503fd54cc"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.3/media-center_0.3.3_darwin_amd64.tar.gz"
      sha256 "431bec72577b8f8de6f312fa87b066c5ab44e25caa575c30371d01b72c8597e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.3/media-center_0.3.3_linux_arm64.tar.gz"
      sha256 "ed2d0a4ebc9a8b12918c593cfcf890fd460d284aebf2d1a4ec51d28620772eeb"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.3.3/media-center_0.3.3_linux_amd64.tar.gz"
      sha256 "2226890e8383c499fe4f8068061c6dd6191e778a2e15333534b2431a217b0a74"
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
