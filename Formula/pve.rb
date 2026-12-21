class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license "MIT"
  version "3.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.2.0/pve-v3.2.0-darwin-arm64"
      sha256 "a26076cedf27c11c53fbe39530d24caa043716a4d507c776329aceee1d369321"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.2.0/pve-v3.2.0-darwin-amd64"
      sha256 "6b47e7c26a9bb1e90fda2e517273a6cbd2e3a9325e19e532fbd657b1b278a1f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.2.0/pve-v3.2.0-linux-arm64"
      sha256 "e7af236254f73ddaae967fe2e49ffc03b4b25de74eed323314ade32f3572fc88"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.2.0/pve-v3.2.0-linux-amd64"
      sha256 "81f7973425042bd6b642bdf59e506d96550c76ade6581a69f13e2a60e35b3216"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.2.0", shell_output("#{bin}/pve version -o json")
  end
end
