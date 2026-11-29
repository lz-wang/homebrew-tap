class MediaCenter < Formula
  desc "Local media library server with a WebUI and Jellyfin-compatible API"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.2/media-center_0.2.2_darwin_arm64.tar.gz"
      sha256 "0d34fe037dbffc5a532e9f839808367e5fa0a8e397bac32037a7ac384b996cc3"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.2/media-center_0.2.2_darwin_amd64.tar.gz"
      sha256 "0ee828e80376a8aaef0b07a15dc4c7fe94a57322150be69be71d10d8b8bd092a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.2/media-center_0.2.2_linux_arm64.tar.gz"
      sha256 "da8a4a58d853c5d317ae7b098a3c6dd2bb411b8f60c8f0dfa1fe010449901369"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/media-center-v0.2.2/media-center_0.2.2_linux_amd64.tar.gz"
      sha256 "ceb122e6e138cfd630006054e2ee558e2a600f5b78c61d02ff1543ad2de1a4fb"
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
