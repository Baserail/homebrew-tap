class Brctl < Formula
  desc "Baserail from your terminal: managed PostgreSQL and object storage"
  homepage "https://baserail.dev/docs/cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Baserail/cli/releases/download/v0.1.1/brctl_0.1.1_darwin_amd64.tar.gz"
      sha256 "e121dccbe1d7d7fcf58c048588ebcd38070c20254d77434258673ead267df0a9"
    end

    on_arm do
      url "https://github.com/Baserail/cli/releases/download/v0.1.1/brctl_0.1.1_darwin_arm64.tar.gz"
      sha256 "4e757141a7ddd04ce48ca155233e245649f5408efb85117c2482b1452e4285f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Baserail/cli/releases/download/v0.1.1/brctl_0.1.1_linux_amd64.tar.gz"
      sha256 "81f4f779413f0d286df575a67e6b0cf1dca47097fc3e9f5f557f3e66904c6e41"
    end

    on_arm do
      url "https://github.com/Baserail/cli/releases/download/v0.1.1/brctl_0.1.1_linux_arm64.tar.gz"
      sha256 "207bd86f8282a59fd31746bd57145c37c9f5a43df40068dc22627791ffd3425c"
    end
  end

  def install
    bin.install "brctl"
    generate_completions_from_executable(bin/"brctl", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brctl version")
  end
end
