class Itb < Formula
  desc "Image processing command-line toolbox"
  homepage "https://github.com/lz-wang/image-tool-box"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.1/itb_0.12.1_macos_arm64.tar.gz"
      sha256 "2b894404887cd8dbf0f46bddf689f095cbc81067c027fc8e986d26590ee96e9d"
    end

    on_intel do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.1/itb_0.12.1_macos_amd64.tar.gz"
      sha256 "26f91f50226144c25a18b3165d0a74f9ee72d04ab6dc98faca4556d47d3bc061"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.1/itb_0.12.1_linux_arm64.tar.gz"
      sha256 "f92d722760c24a1e7a2c7c86f15f60b29f8c029a877e24085d86b37b6d934c1b"
    end

    on_intel do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.1/itb_0.12.1_linux_amd64.tar.gz"
      sha256 "8bb4bf9df9aacd10635c855ba04b94e7b397d231f16db2dbb7745177ca13fad5"
    end
  end

  def install
    bin.install "itb"
  end

  test do
    assert_match "itb version v0.12.1", shell_output("#{bin}/itb version")
  end
end
