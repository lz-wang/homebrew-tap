class HomelabPanel < Formula
  desc "Lightweight dashboard for personal homelabs"
  homepage "https://github.com/lz-wang/homelab-panel"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/homelab-panel/releases/download/v0.6.0/homelab-panel_0.6.0_darwin_arm64.tar.gz"
      sha256 "a7e15a9329272da47a2065ce0f0e4f0490c48ee44f087353c2f766673427db52"
    end

    on_intel do
      url "https://github.com/lz-wang/homelab-panel/releases/download/v0.6.0/homelab-panel_0.6.0_darwin_amd64.tar.gz"
      sha256 "c123a5410f8d84f4b72ed6e90b6624c016dd92eadeaeb047a6bbb5699dfc8d31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/homelab-panel/releases/download/v0.6.0/homelab-panel_0.6.0_linux_arm64.tar.gz"
      sha256 "2053ed784210740f30266a9b805ffde2d4f5e1e37409d48b66e2ce63cfd78b19"
    end

    on_intel do
      url "https://github.com/lz-wang/homelab-panel/releases/download/v0.6.0/homelab-panel_0.6.0_linux_amd64.tar.gz"
      sha256 "1fd772c6dc3a7c771f2f50ed2697d9e2f6ebfec368345ab6b8fd79a22912d8de"
    end
  end

  def install
    bin.install "homelab-panel"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/homelab-panel version")
  end
end
