class Olef < Formula
  desc "Drive Android apps from the command-line with streaming JSON events"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/olef/releases/download/v3.19.2/olef-aarch64-apple-darwin.tar.gz"
      sha256 "84a1689b5cfc1f8181630d3c121a276dd347ab63addc5396794071267a957a09"
    else
      url "https://github.com/olef-dev/olef/releases/download/v3.19.2/olef-x86_64-apple-darwin.tar.gz"
      sha256 "fc188a65653c95e0344d01a5fd565bacf85418ac9fb5f0dec0a0cc9d99c1a955"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/olef/releases/download/v3.19.2/olef-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "192a1238ae94d7c09357db49a44d7dfb4f74224bc25b4732bee8fd8e4a167b63"
    else
      url "https://github.com/olef-dev/olef/releases/download/v3.19.2/olef-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa5fb4b160f821e72af8ab2c27c305c96f9c5c7e41c65e1653f324c2290484fc"
    end
  end

  def install
    bin.install "olef"
    # The pre-rename command; v2 scripts keep working.
    bin.install_symlink "olef" => "shadowdroid"
    prefix.install "LICENSE.md" if File.exist?("LICENSE.md")
    prefix.install "THIRD-PARTY-NOTICES.txt" if File.exist?("THIRD-PARTY-NOTICES.txt")
  end

  test do
    assert_match "olef #{version}", shell_output("#{bin}/olef --version")
  end
end
