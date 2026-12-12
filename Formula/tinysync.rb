class Tinysync < Formula
  desc "File sync server for HomeLab with WebDAV, S3 and SFTP sources"
  homepage "https://github.com/lz-wang/tinysync"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.17.0/tinysync_0.17.0_darwin_arm64.tar.gz"
      sha256 "94b4caa2fad45b80628c3d63f22901ba7643cc9ada14493cd33c868995064740"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.17.0/tinysync_0.17.0_darwin_amd64.tar.gz"
      sha256 "51e193e7219c1bcc71b95b62beb65403d317343a82b4d71ada77e654b8b661f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.17.0/tinysync_0.17.0_linux_arm64.tar.gz"
      sha256 "4d0a58d4c5d27e65b85db0e05bd430b475c62ecabcf1326abbaaede536b819e5"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.17.0/tinysync_0.17.0_linux_amd64.tar.gz"
      sha256 "ade375f0e42e8aeeffb956d406292f04ebc910d7061552486b2d0879df018541"
    end
  end

  def install
    bin.install "tinysync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinysync --version")
  end
end
