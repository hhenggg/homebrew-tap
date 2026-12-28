# Written by the Homebrew workflow of hhenggg/tandem. Do not edit by hand.
class Tandem < Formula
  desc "Zero-downtime Docker Compose deployments on a single server"
  homepage "https://github.com/hhenggg/tandem"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hhenggg/tandem/releases/download/v0.2.0/tandem_0.2.0_darwin_arm64.tar.gz"
      sha256 "3273b41a6afc7eddf8bf7f26408f2b3c8acd6f6bf92fd20e2d13ec2ad2aee59b"
    end
    on_intel do
      url "https://github.com/hhenggg/tandem/releases/download/v0.2.0/tandem_0.2.0_darwin_amd64.tar.gz"
      sha256 "c1799627ad1526c7e9741f850f794fd9eb85be56d4f562a29487023298c15651"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenggg/tandem/releases/download/v0.2.0/tandem_0.2.0_linux_arm64.tar.gz"
      sha256 "870916f695bda9476dea2d886200aa21a19a19f4d81ed88e17a2872ffff79ce6"
    end
    on_intel do
      url "https://github.com/hhenggg/tandem/releases/download/v0.2.0/tandem_0.2.0_linux_amd64.tar.gz"
      sha256 "b3bc0ac9f390ea8e5d835534e78c4262c12b8a2f3e18b8dd5cc0de4af0f8a70e"
    end
  end

  def install
    bin.install "tandem"
  end

  test do
    assert_match "tandem version v#{version}", shell_output("#{bin}/tandem --version")
  end
end
