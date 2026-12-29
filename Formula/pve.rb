class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license :cannot_represent
  version "3.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.0/pve-v3.6.0-darwin-arm64"
      sha256 "b76a61062aa730b4183a5d73aceb1bcb3118019dbae237d8e9dca2d7905f3760"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.0/pve-v3.6.0-darwin-amd64"
      sha256 "4600143d8e3145e20a820eb6ee46d38b1468730002ae662cf434a05ba7fa510b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.0/pve-v3.6.0-linux-arm64"
      sha256 "de0af9f9c964f4489ad676252b55443b865c888e655b96caf6832debae6fd6e2"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.6.0/pve-v3.6.0-linux-amd64"
      sha256 "5eeb1588e0fd545dc2bf81ad54f25a73f7257ffadbd3a6ff31155694fb5e7518"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.6.0", shell_output("#{bin}/pve version -o json")
  end
end
