class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.2/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "04fe226d1464c98a41c2f3421c7eaa96614987dce55100f10c102a7b3ae37457"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.2/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "4be689658e98f79dfdd83eb4f98894b1a1a023013c93f9c0c2cdc7d193366566"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.2/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea581ed181bd84a0d7593689ef5a463702a7bc1832b2a1aa88dd7d2e2706c55c"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.2/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "994dc24acc94dc94e2fff77e8054fe525167f03959a740c79a057f28398487b5"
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
