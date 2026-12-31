class Itb < Formula
  desc "Image processing command-line toolbox"
  homepage "https://github.com/lz-wang/image-tool-box"
  version "0.13.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.13.0/itb_0.13.0_macos_arm64.tar.gz"
      sha256 "2363d568f241d03e9793cc189ef718153d6fc33ee0331797b63ab0d401517ddb"
    end
    on_intel do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.13.0/itb_0.13.0_macos_amd64.tar.gz"
      sha256 "07f19aca62287e7b8041bacaec56dad021614a82a52d6bfa20a196c07bf7cd65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.13.0/itb_0.13.0_linux_arm64.tar.gz"
      sha256 "e665c7675263fb031f3974038255efd8da45439b7054129fc4b3bac794de3524"
    end
    on_intel do
      url "https://github.com/lz-wang/image-tool-box/releases/download/v0.13.0/itb_0.13.0_linux_amd64.tar.gz"
      sha256 "508a768006dc5bbbd33275ffdf29e2c6b701234f24e8afc6b665eb481784351a"
    end
  end

  def install
    bin.install "itb"
    bash_completion.install "completions/itb.bash" => "itb"
    zsh_completion.install "completions/_itb"
    fish_completion.install "completions/itb.fish"
    pkgshare.install "completions/_itb.ps1"
  end

  test do
    assert_equal "itb v#{version}", shell_output("#{bin}/itb --version").strip
    assert_path_exists bash_completion/"itb"
    assert_path_exists zsh_completion/"_itb"
    assert_path_exists fish_completion/"itb.fish"
    assert_path_exists pkgshare/"_itb.ps1"
  end
end
