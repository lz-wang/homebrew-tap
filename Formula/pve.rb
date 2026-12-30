class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license :cannot_represent
  version "3.6.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.1/pve-v3.6.1-darwin-arm64"
      sha256 "2450019f132250f0f7ac0aa711668a8d3f21f102894fd43d152ce8cc4755951d"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.1/pve-v3.6.1-darwin-amd64"
      sha256 "37e9b5d3ad79f129e7f568f5338e6e5a2fdd8327edd812f2120e4f28f99949af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.1/pve-v3.6.1-linux-arm64"
      sha256 "9e5933cb642c64feee84e0fc3ee4a35f10ab5ce379b9165d8f7c1426aab2c711"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.1/pve-v3.6.1-linux-amd64"
      sha256 "a538c79c76a4c33f1401ac0cc6c759c42a7b8c90a6213a777c14d9dac87604a9"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.6.1", shell_output("#{bin}/pve version -o json")
  end
end
