class Enozunu < Formula
  desc "Cross-provider configuration materializer for AI agent tooling"
  homepage "https://github.com/tooppoo/enozunu"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Darwin_arm64.tar.gz"
      sha256 "4190c884b77353606dc8be15f8597ca36f03093868c380d513df06fc81e7989f"
    end

    on_intel do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Darwin_x86_64.tar.gz"
      sha256 "b909f22459494e03a6a29c68b535ac39276839efdf5c97ea6be213dd537c39d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Linux_aarch64.tar.gz"
      sha256 "ef07713020a42806d9251dd54cb1839bf87f28943e8fc455eb31993f28902b67"
    end

    on_intel do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Linux_x86_64.tar.gz"
      sha256 "58c6cba3d4d00ac9e2abddc59a99c17efa3bb01d003cb8ac3bb8c25602666955"
    end
  end

  def install
    bin.install "enozunu"

    pkgshare.install "README.md" if File.exist?("README.md")
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
    pkgshare.install "third_party_licenses" if Dir.exist?("third_party_licenses")
  end

  test do
    output = shell_output("#{bin}/enozunu --version")
    assert_match version.to_s, output
  end
end
