class Tinysync < Formula
  desc "File sync server for HomeLab with WebDAV, S3 and SFTP sources"
  homepage "https://github.com/lz-wang/tinysync"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.18.0/tinysync_0.18.0_darwin_arm64.tar.gz"
      sha256 "3f5032044ae50b030304400e7a5b82bebe3dc8925025f63cdb328c7491cbbe7e"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.18.0/tinysync_0.18.0_darwin_amd64.tar.gz"
      sha256 "4a4fc75f982136a53b6188a8ee9f7b43aaf7cfabc9959b9bc08c72e2d56aa512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.18.0/tinysync_0.18.0_linux_arm64.tar.gz"
      sha256 "1e52e1cb06357e8c96f2505ab4bc02c9f679100e8eefc4cc7130ae0af01bb0e3"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.18.0/tinysync_0.18.0_linux_amd64.tar.gz"
      sha256 "28b0423cc982049bb66dc57eebb80631f1359639eb6bed92baba9cdaa9f2868c"
    end
  end

  def install
    bin.install "tinysync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinysync --version")
  end
end
