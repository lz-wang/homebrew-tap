class Tinysync < Formula
  desc "File sync server for HomeLab with WebDAV, S3 and SFTP sources"
  homepage "https://github.com/lz-wang/tinysync"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_darwin_arm64.tar.gz"
      sha256 "7866c00827184f7019e109517598e2b9c0d658a65e3c97253009a8fae1cb4eb6"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_darwin_amd64.tar.gz"
      sha256 "051118d90a303c2384cb236da6c4dc5e1e130de5860f4a0b5c81b5e3105728fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_linux_arm64.tar.gz"
      sha256 "5d37999d264992f86373ffac3c2ae6f7d52158def85a8fb2ec2d51c2450d9b3e"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_linux_amd64.tar.gz"
      sha256 "d4c0af0f4828494f339c858b27e3b521d18e2d26bc9534e8d9c27a8cc8d2cbc7"
    end
  end

  def install
    bin.install "tinysync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinysync --version")
  end
end
