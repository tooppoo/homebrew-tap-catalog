class ReportageAT00 < Formula
  desc "Explicit, runtime-agnostic, coverage-aware E2E scenario runner"
  homepage "https://github.com/tooppoo/reportage"
  version "0.0.8"
  license "Apache-2.0"
  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Darwin_arm64.tar.gz"
      sha256 "05a67a462d4132e36e9a08ade913d24cf7bca5bc4415b3d3d74838eff8bac91e"
    end

    on_intel do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Darwin_x86_64.tar.gz"
      sha256 "da1db01b1a283a980e4cb605a12264babb9014493f1f96488a8b4c71f9bc3ec6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Linux_aarch64.tar.gz"
      sha256 "68f4714a6055d49a7a1713cd18c2595e43daff75675c08424e309cd581d29f8f"
    end

    on_intel do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Linux_x86_64.tar.gz"
      sha256 "ec917f25b3cfbed40f444b641b48461dd936f4903def6e25aa741fc6f4d4a2cd"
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
