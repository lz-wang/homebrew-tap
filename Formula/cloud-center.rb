class CloudCenter < Formula
  desc "Monitor homelab nodes and run tasks"
  homepage "https://github.com/lz-wang/homebrew-tap"
  version "0.1"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.1/cloud-center_0.1_darwin_arm64.tar.gz"
      sha256 "2659f589da2b28f550b49aaf7987b63df782b2bbc236c851356f5435b7a7221c"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.1/cloud-center_0.1_darwin_amd64.tar.gz"
      sha256 "3a8d79b4f4ca339855da6d356e42413758abcd1056c73ecaf62ebd02f2908a5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.1/cloud-center_0.1_linux_arm64.tar.gz"
      sha256 "8cdb2b0f5b7286f26aa6fdcb9d83f3043fedb09f18590ee3168f735d4b36b679"
    end

    on_intel do
      url "https://github.com/lz-wang/homebrew-tap/releases/download/cloud-center-v0.1/cloud-center_0.1_linux_amd64.tar.gz"
      sha256 "14fd0140c31832da12f6a569d896860a913920cf4b1f48c0a086516c3881fe3d"
    end
  end

  def install
    bin.install "cloud-center"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cloud-center --version").strip
  end
end
