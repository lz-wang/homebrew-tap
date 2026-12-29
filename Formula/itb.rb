class Itb < Formula
  desc "Image processing command-line toolbox"
  homepage "https://github.com/lz-wang/image-tool-box"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.0/itb_0.12.0_macos_arm64.tar.gz"
      sha256 "095d471e2d784c15ee962068d51dd52744995fbe7e4042b835cf913f537aa429"
    end

    on_intel do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.0/itb_0.12.0_macos_amd64.tar.gz"
      sha256 "f7d3f7ba22f2f582fb8a1705ec65770041503b678e5738de6742fb9efa54abc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.0/itb_0.12.0_linux_arm64.tar.gz"
      sha256 "d7aea947b7bb2169b27733ddb893b5c3c36cd2fbc39df8e4ffc004713bf8bc70"
    end

    on_intel do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.12.0/itb_0.12.0_linux_amd64.tar.gz"
      sha256 "29a07d38b87d55d044d1aad76389ec1b620f85c128b71833b03894d88a9b4b9d"
    end
  end

  def install
    bin.install "itb"
  end

  test do
    assert_match "itb version v0.12.0", shell_output("#{bin}/itb version")
  end
end
