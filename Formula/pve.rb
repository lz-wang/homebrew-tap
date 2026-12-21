class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license "MIT"
  version "3.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.3.0/pve-v3.3.0-darwin-arm64"
      sha256 "e7d213ab0a57b4511b94b48bd447c5972698e0b0a89b5b5d490d2ed9e07f9416"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.3.0/pve-v3.3.0-darwin-amd64"
      sha256 "6404add15a743170674a22f38f4e385c02f8033c90e09daabd725538d5714e1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.3.0/pve-v3.3.0-linux-arm64"
      sha256 "05a09d8e9dc76ddd2b2d21c319b620f92079452963ba9a1de08ace3a879dfce7"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.3.0/pve-v3.3.0-linux-amd64"
      sha256 "f36faa7416721117fdc6abb292a3727b22a66308361dd7e7192a560687391e0b"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.3.0", shell_output("#{bin}/pve version -o json")
  end
end
