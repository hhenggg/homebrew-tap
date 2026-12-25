# Written by the Homebrew workflow of hhenggg/tandem. Do not edit by hand.
class Tandem < Formula
  desc "Zero-downtime Docker Compose deployments on a single server"
  homepage "https://github.com/hhenggg/tandem"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hhenggg/tandem/releases/download/v0.1.0/tandem_0.1.0_darwin_arm64.tar.gz"
      sha256 "d942ffbb9e917197945ba5232da6f2c402b39f0083deb1841ead4ae1a7958f02"
    end
    on_intel do
      url "https://github.com/hhenggg/tandem/releases/download/v0.1.0/tandem_0.1.0_darwin_amd64.tar.gz"
      sha256 "a14116891df0f30281f2e3a7ed53c910eb38ce62cc4338cfa4ce2aa47087fb00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenggg/tandem/releases/download/v0.1.0/tandem_0.1.0_linux_arm64.tar.gz"
      sha256 "e5bdee6766d8158b45f7813fca38066d3a8d706d98e6ee3dd7c177850b692463"
    end
    on_intel do
      url "https://github.com/hhenggg/tandem/releases/download/v0.1.0/tandem_0.1.0_linux_amd64.tar.gz"
      sha256 "8fffb4a1fd5c4ddd23434501531ff4735a2698b47be2b3191517d57539befe62"
    end
  end

  def install
    bin.install "tandem"
  end

  test do
    assert_match "tandem version v#{version}", shell_output("#{bin}/tandem --version")
  end
end
