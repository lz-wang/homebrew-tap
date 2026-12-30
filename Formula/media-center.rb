class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.0/media-center_0.8.0_darwin_arm64.tar.gz"
      sha256 "348ee10b2df6f154e7b8a5501e6f84fa662b49d15016441d494b69fede4a45ce"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.0/media-center_0.8.0_darwin_amd64.tar.gz"
      sha256 "db68af60fc5f4e384b769572eb50a1f05bd26df29c4a89fa69eaf3b787e9ce18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.0/media-center_0.8.0_linux_arm64.tar.gz"
      sha256 "fda17fa1981bff7108912f05be7cd936c734412716a4f624df01fb61534d44a1"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.8.0/media-center_0.8.0_linux_amd64.tar.gz"
      sha256 "aa548e24b4c24f550f9306324304c203544e21fac574d7c811a104f7f6201e52"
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
