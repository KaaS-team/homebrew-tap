class Factory < Formula
  desc "Plans work into tickets and runs them on parallel coding-agent sessions"
  homepage "https://github.com/KaaS-team/factory"
  version "9.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KaaS-team/factory/releases/download/v9.2.0/factory_darwin_arm64.tar.gz"
      sha256 "89e330f6b0575f43564779b8c170b8016d54082a8eaac9a9662560e06f934129"
    end
    on_intel do
      url "https://github.com/KaaS-team/factory/releases/download/v9.2.0/factory_darwin_amd64.tar.gz"
      sha256 "a28484ac7f1cca772a14f6ef7f8a63aa2122089ed72f9b56717f905ef3a8f059"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaaS-team/factory/releases/download/v9.2.0/factory_linux_arm64.tar.gz"
      sha256 "0517647b4ab20caab8ce1c6d28e0292d95227bfc2e78172bca951bb232698c0c"
    end
    on_intel do
      url "https://github.com/KaaS-team/factory/releases/download/v9.2.0/factory_linux_amd64.tar.gz"
      sha256 "2a4a7104c7f94e0d05ece64381951e793f077b1d09cba91d6ebefe3340ec9643"
    end
  end

  def install
    bin.install "factory"
  end

  test do
    system "#{bin}/factory", "version"
  end
end
