class Reportage < Formula
  desc "Explicit, runtime-agnostic, coverage-aware E2E scenario runner"
  homepage "https://github.com/tooppoo/reportage"
  version "0.0.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Darwin_arm64.tar.gz"
      sha256 "8270befcd2395d22bcd52a2e48492e66784169e37d4b1108fb8ccc2e5389f34d"
    end

    on_intel do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Darwin_x86_64.tar.gz"
      sha256 "73fb883f276cadd64e7d5898f1f46b2d54be03de918b043f4415ec8a44b0de17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Linux_aarch64.tar.gz"
      sha256 "64e10bc302d569d89cd47dd1b95bc5189e6db879480a0a6df8768442a920c2fe"
    end

    on_intel do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Linux_x86_64.tar.gz"
      sha256 "4cef061805dbdde03d3ee454b6b276243d78c9d64abc6088aafcd351e81c5719"
    end
  end

  def install
    bin.install "reportage"

    pkgshare.install "README.md" if File.exist?("README.md")
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
    pkgshare.install "third_party_licenses" if Dir.exist?("third_party_licenses")
  end

  test do
    output = shell_output("#{bin}/reportage --version")
    assert_match version.to_s, output
  end
end
