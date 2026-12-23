class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "fce2e3d99f67f57676e9987298ea49ae022358c04d08298c5083a8716e8a16fe"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "899db1cf2c841242405850b192efca3d4757bab4dd4f96a0edd4de562d96b849"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d3225b78c640725b07ec1d0aa06586b1e0ab942feaccd8672d3e9003553bdfa"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80e83fea1a132c33c74d085bb8849aac9a2c930e3522ed5580d55cff8c0f42b3"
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
