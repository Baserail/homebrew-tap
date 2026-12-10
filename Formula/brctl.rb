class Brctl < Formula
  desc "Baserail from your terminal: managed PostgreSQL and object storage"
  homepage "https://baserail.dev/docs/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Baserail/cli/releases/download/v0.1.0/brctl_0.1.0_darwin_amd64.tar.gz"
      sha256 "324da73ab99fe50e4defef728d73ae26c5785e2e50c4c98c46c114ffac24adf1"
    end

    on_arm do
      url "https://github.com/Baserail/cli/releases/download/v0.1.0/brctl_0.1.0_darwin_arm64.tar.gz"
      sha256 "786aa3d60a74e38afb3e0468496c730c556fc53c7e35df6c78a0a24ad9ca80c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Baserail/cli/releases/download/v0.1.0/brctl_0.1.0_linux_amd64.tar.gz"
      sha256 "f3ceb085e2bacfcf754fff49258b9960d39d344aa827e625893eea9aa56ed54e"
    end

    on_arm do
      url "https://github.com/Baserail/cli/releases/download/v0.1.0/brctl_0.1.0_linux_arm64.tar.gz"
      sha256 "7c6fc1dec725c753f90ac1329eda4fb5dca13b263950d9437eefcdd5fd6fd99c"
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
