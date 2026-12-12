class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.0/media-center_0.4.0_darwin_arm64.tar.gz"
      sha256 "1314c1b00d94e2085b25695be991b4054bd2872713bf0bb284ef92e8f2b0b6f1"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.0/media-center_0.4.0_darwin_amd64.tar.gz"
      sha256 "dccff6ae4ad1403b7a7a33eb1a5a83bd49654811336ac3e7a816a3faa81a0dd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.0/media-center_0.4.0_linux_arm64.tar.gz"
      sha256 "677473d299fefe210c695b8704862ff867cfb6c3ce9975058bffd498ee5985df"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.4.0/media-center_0.4.0_linux_amd64.tar.gz"
      sha256 "c34ff51ef20b2f0761ec8374cbeeffe3dec3292feb2a0d0f97839f71964db1a9"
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
