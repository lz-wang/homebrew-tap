class Tinysync < Formula
  desc "File sync server for HomeLab with WebDAV, S3 and SFTP sources"
  homepage "https://github.com/lz-wang/tinysync"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_darwin_arm64.tar.gz"
      sha256 "c8b489099d483e87fd163e1c3bbdcfec2158f31ca22ce0ea1921fd9954f31e7a"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_darwin_amd64.tar.gz"
      sha256 "9e9c1701c651024cfe28a9e0f4b62431e7e946501bedef9080b7ffa976137240"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_linux_arm64.tar.gz"
      sha256 "8b9ba04dd6f02eb0eb7538399b112ac64c9cf98d964284f634712c9e31ab5286"
    end

    on_intel do
      url "https://github.com/lz-wang/tinysync/releases/download/v0.19.0/tinysync_0.19.0_linux_amd64.tar.gz"
      sha256 "e8452a5e50ac170083e853c599e2725e44cc61c9b40a0750254457413223d0fc"
    end
  end

  def install
    bin.install "tinysync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinysync --version")
  end
end
