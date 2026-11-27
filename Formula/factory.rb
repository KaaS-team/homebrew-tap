class Factory < Formula
  desc "KaaS Factory command line"
  homepage "https://kaas.team"
  version "9.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KaaS-team/factory/releases/download/v9.1.0/factory_darwin_arm64.tar.gz"
      sha256 "a873145e8a235f9dff32add43a20e3123f389c666ef31817d6ef9d52ec4a8144"
    end
    on_intel do
      url "https://github.com/KaaS-team/factory/releases/download/v9.1.0/factory_darwin_amd64.tar.gz"
      sha256 "797a3892178ea451d44d81644d5d85b5a9be34b5b35597e56eb4bff9d322d335"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaaS-team/factory/releases/download/v9.1.0/factory_linux_arm64.tar.gz"
      sha256 "807255a80655a656a868abf5b8a7f89c00241789cd5bbba11d1a6931d2e7c48a"
    end
    on_intel do
      url "https://github.com/KaaS-team/factory/releases/download/v9.1.0/factory_linux_amd64.tar.gz"
      sha256 "2d2dfbaaa1092245513b684fead2719fe32bca1ed2e5784d76d34159393e7c06"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
