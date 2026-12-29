class Pve < Formula
  desc "Personal HomeLab Proxmox VE CLI"
  homepage "https://github.com/lz-wang/pve-cli"
  license :cannot_represent
  version "3.5.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.1/pve-v3.5.1-darwin-arm64"
      sha256 "32575d708cead4bbe8f902b0c4348ef0f152ce7bb2ff571e145c9b59a756e7d2"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.1/pve-v3.5.1-darwin-amd64"
      sha256 "5ef2fea28e36099f711f4a71a9253ba45c6b1b73ee0dfcd76c3eb76dc18bd7f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.1/pve-v3.5.1-linux-arm64"
      sha256 "f72f99b30b1af96c582321bce45a2db48e14c60b178b5c887ae8b1c1bf8b999b"
    else
      url "https://github.com/lz-wang/pve-cli/releases/download/v3.5.1/pve-v3.5.1-linux-amd64"
      sha256 "aa1fd4b8c00310965d7c65b3825a0b3e9a093c55f99c5721de277f48ed597c28"
    end
  end

  def install
    binary = Dir["pve-*"].first
    chmod 0755, binary
    bin.install binary => "pve"
  end

  test do
    assert_match "v3.5.1", shell_output("#{bin}/pve version -o json")
  end
end
