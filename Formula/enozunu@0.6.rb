class EnozunuAT06 < Formula
  desc "Cross-provider configuration materializer for AI agent tooling"
  homepage "https://github.com/tooppoo/enozunu"
  version "0.6.0"
  license "Apache-2.0"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Darwin_arm64.tar.gz"
      sha256 "b04658506b0f679b4a4a952ffbdc25397883910966beb943709a3c06a99a9f7c"
    end

    on_intel do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Darwin_x86_64.tar.gz"
      sha256 "337fca2c991f8dd6cfc1c98b39c51ab9dd27146a9b53488e786f53d8ee621b79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Linux_aarch64.tar.gz"
      sha256 "cff45af51358a7feaaa4de0be261009a85bba2635713651f1134b2b98a97109d"
    end

    on_intel do
      url "https://github.com/tooppoo/enozunu/releases/download/#{version}/enozunu_#{version}_Linux_x86_64.tar.gz"
      sha256 "33b39ea32dc83e73300f0fbcd27dd4951ca982dbd42f2119934acc9232eb4a7b"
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
