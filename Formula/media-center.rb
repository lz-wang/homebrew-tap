class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.0/media-center_0.10.0_darwin_arm64.tar.gz"
      sha256 "5dcea9b592eab0d9ccde3780748ce74d95658849f0c2a2896e9e4242de90f9b3"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.0/media-center_0.10.0_darwin_amd64.tar.gz"
      sha256 "e3b9adccb76e282d14eb841bdd88aa7b93d0702f27890991a4c9af36a0531912"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.0/media-center_0.10.0_linux_arm64.tar.gz"
      sha256 "c1374867de8e49992c7b9a940be9ecb2128b851d7e19bce6638a22ff4d975961"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.10.0/media-center_0.10.0_linux_amd64.tar.gz"
      sha256 "e6e3615ba868e88016e82c345193fb2c6b82f0f81630061bbdb91324eb04cb08"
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
