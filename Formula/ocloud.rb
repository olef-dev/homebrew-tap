class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.19.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "f0fd93d653fbf3d5892b23e5660dc5abe777f88c1356d080427232cb6ed9f707"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.19.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "864183daf99cfa85a60b1d91828aa5f581071709d5c58a7f86d347381b3f630b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.19.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b9798d197319d133ae991b2c0c2943ff54fae9896d81babfb48e75859318f86"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.19.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0ae42d037d9719c7947c1ea699266b574bd9e98512024acb937955799ac5ec3"
    end
  end

  def install
    bin.install "ocloud"
    bin.install "olef-mcp"
    prefix.install "LICENSE.md" if File.exist?("LICENSE.md")
    prefix.install "THIRD-PARTY-NOTICES.txt" if File.exist?("THIRD-PARTY-NOTICES.txt")
  end

  test do
    assert_match "ocloud #{version}", shell_output("#{bin}/ocloud --version")
    assert_match "olef-mcp", shell_output("#{bin}/olef-mcp --help")
  end
end
