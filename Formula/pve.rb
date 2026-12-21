class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license "MIT"
  version "3.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.4.0/pve-v3.4.0-darwin-arm64"
      sha256 "e8eba72abbe4c3f8d485dca7bd68ab80ac786f08333343393fb9e8aea3eaead8"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.4.0/pve-v3.4.0-darwin-amd64"
      sha256 "68fc23569c61ff1a9adb979c79ad5a3da9963337864fe671cc7b5ff1b4e40abd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.4.0/pve-v3.4.0-linux-arm64"
      sha256 "04c90c491d9b9b8945786f47ab6fdcad3b3707f6298082bb8e8f6fef289d9c5b"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.4.0/pve-v3.4.0-linux-amd64"
      sha256 "4d869ae6efb45465b58c5bf2f2c4a9a4c344a489dea6eafba36d29adf9de6a3a"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.4.0", shell_output("#{bin}/pve version -o json")
  end
end
