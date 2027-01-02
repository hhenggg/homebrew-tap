# Written by the Homebrew workflow of hhenggg/tandem. Do not edit by hand.
class Tandem < Formula
  desc "Zero-downtime Docker Compose deployments on a single server"
  homepage "https://github.com/hhenggg/tandem"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hhenggg/tandem/releases/download/v0.3.0/tandem_0.3.0_darwin_arm64.tar.gz"
      sha256 "5615ad55060f3a648c97460ae68af1f8dcb3b918941fb7e50f64f8331f738cda"
    end
    on_intel do
      url "https://github.com/hhenggg/tandem/releases/download/v0.3.0/tandem_0.3.0_darwin_amd64.tar.gz"
      sha256 "09efdd7b9377d7b6807f7cd3face40eff26c77a59270d76d2f6d08c6087ca064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenggg/tandem/releases/download/v0.3.0/tandem_0.3.0_linux_arm64.tar.gz"
      sha256 "fcd67eb2c8ad7c66ada79146acce73140ad81f029c28b1e07f9c4de186c39cb6"
    end
    on_intel do
      url "https://github.com/hhenggg/tandem/releases/download/v0.3.0/tandem_0.3.0_linux_amd64.tar.gz"
      sha256 "99c3c2cd9faf562214790b9411880963208587afea0892b6b457807e07848771"
    end
  end

  def install
    bin.install "tandem"
  end

  test do
    assert_match "tandem version v#{version}", shell_output("#{bin}/tandem --version")
  end
end
