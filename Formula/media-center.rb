class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.0/media-center_0.2.0_darwin_arm64.tar.gz"
      sha256 "498079852c3e61411f020fb86f6b15e94ac4d3097ffd3e9f85db9f5d30112e06"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.0/media-center_0.2.0_darwin_amd64.tar.gz"
      sha256 "1aed67c2743aca938400bdb51ab9fdeb563b9a1914998ea025240a4f42a725b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.0/media-center_0.2.0_linux_arm64.tar.gz"
      sha256 "de5309da16acc44aa7bd90cb23176e70eae53b71215d5a71e328e31744ba1db1"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.0/media-center_0.2.0_linux_amd64.tar.gz"
      sha256 "464e078932543eb7c31f92b7d420920818aab14f40537b9d50d60e9e74f6e9cc"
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
