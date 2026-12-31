class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license :cannot_represent
  version "3.6.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.2/pve-v3.6.2-darwin-arm64"
      sha256 "d3c67f9655339c1853acff96e9727a5c7e2bb2c6a104d34f2d952ea5b2b7f888"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.2/pve-v3.6.2-darwin-amd64"
      sha256 "afc0ad6dad7ddd8e10085b8dbe5cba2ba8736f4e30e13fd98fbce52357c6e19f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.2/pve-v3.6.2-linux-arm64"
      sha256 "32e6226413a96a9c5c1bb9693e3f19a8fbd29502cef60cf22c694d7b358ad8dd"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.2/pve-v3.6.2-linux-amd64"
      sha256 "2a3da1f997c85f0638477aac078ee082c92a30f5936184473f3bceef4d73cf51"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.6.2", shell_output("#{bin}/pve version -o json")
  end
end
