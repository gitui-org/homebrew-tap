class Gitui < Formula
  desc "Blazing fast terminal-ui for git written in Rust"
  homepage "https://github.com/gitui-org/gitui"
  version "0.28.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gitui-org/gitui/releases/download/v#{version}/gitui-mac.tar.gz"
      sha256 "3b519a593383841289361bacf579d4a222169aa7ebbdeae6cc449d488d8bb967"
    else
      url "https://github.com/gitui-org/gitui/releases/download/v#{version}/gitui-mac-x86.tar.gz"
      sha256 "27e2f558ca7ebbc7b5fc4c1f61285355d2ea4735610e906579e5b3c8736e7685"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gitui-org/gitui/releases/download/v#{version}/gitui-linux-aarch64.tar.gz"
      sha256 "2a640da05b73e9152a7bf92bfd7c23acd9d60438f4f2cabb62357014a5fd7c28"
    else
      url "https://github.com/gitui-org/gitui/releases/download/v#{version}/gitui-linux-x86_64.tar.gz"
      sha256 "f6149b9ae203397158b0c89c13cfde718e7121d3d3cd2ebc597f93d6628d9b5b"
    end
  end

  def install
    bin.install "gitui"
  end

  test do
    system "#{bin}/gitui", "--version"
  end
end
