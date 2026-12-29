class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license :cannot_represent
  version "3.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.0/pve-v3.5.0-darwin-arm64"
      sha256 "70370302e060da4e0559de0b2972233a123fa8e041f7d9f1edd7915336470bed"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.0/pve-v3.5.0-darwin-amd64"
      sha256 "e457b0a8b6419a2740fb9e8351fe9edfb7ae14262a087668edbd08f0f52dad3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.0/pve-v3.5.0-linux-arm64"
      sha256 "21ecd5416271745949df20a215e5ca5d2e32305870c643a8bb506eb156e7da7c"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.0/pve-v3.5.0-linux-amd64"
      sha256 "37413535cffe6a7b770c8e9f3ebad1f578eeafdb3fab3a7f2232bdeb248d15a2"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.5.0", shell_output("#{bin}/pve version -o json")
  end
end
