class Brctl < Formula
  desc "Baserail from your terminal: managed PostgreSQL and object storage"
  homepage "https://baserail.dev/docs/cli"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Baserail/cli/releases/download/v0.1.2/brctl_0.1.2_darwin_amd64.tar.gz"
      sha256 "5654d043ad6d7d01d55e9cd2bd98e3ddfdfb759c173bc802cff19ce0996326a7"
    end

    on_arm do
      url "https://github.com/Baserail/cli/releases/download/v0.1.2/brctl_0.1.2_darwin_arm64.tar.gz"
      sha256 "7533f8aef4f382ef52e032abe2eac4853ba34dcecc547aaa6de78247a75b3059"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Baserail/cli/releases/download/v0.1.2/brctl_0.1.2_linux_amd64.tar.gz"
      sha256 "41b9a1a4de1ee1c8cdff43ebee9af06759faace763881fe760c24ebee15c02c1"
    end

    on_arm do
      url "https://github.com/Baserail/cli/releases/download/v0.1.2/brctl_0.1.2_linux_arm64.tar.gz"
      sha256 "a8fee0daf41d642870e4190072e3859eeaa9537f6fd6c97b37e0575a1d591d8d"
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
