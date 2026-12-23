class Reportage < Formula
  desc "Explicit, runtime-agnostic, coverage-aware E2E scenario runner"
  homepage "https://github.com/tooppoo/reportage"
  version "0.0.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Darwin_arm64.tar.gz"
      sha256 "a672d96dfd0a130ed89afd794c02ca21a123a7497099aefae484175bd1555fa6"
    end

    on_intel do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Darwin_x86_64.tar.gz"
      sha256 "0cea7676252945930ceccc5cf977665b90034ffc08ff144f7fc58a5663627e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Linux_aarch64.tar.gz"
      sha256 "c6693b29499ad41fe5d507c542becdd533459eaf5e35c2b49b433207923ee177"
    end

    on_intel do
      url "https://github.com/tooppoo/reportage/releases/download/#{version}/reportage_#{version}_Linux_x86_64.tar.gz"
      sha256 "8fdf6921447d044ebd14c20fd2564f09e581ab5330de19952bcd9958f08cf146"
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
