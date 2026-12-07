class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.5.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "32608c825a74140881ce06f3009fdad8ef632d92dae8f198343cadb8c9f8c70f"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.5.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "0ff2bacc6e2aae8f42390ab083604300968cca3bb89892110d68050e375b8f42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.5.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac831f82ddcd5f7f5f4ab41802097025e60f3bcc96fade482b672f023bc6ead9"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.5.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8be5f458d6a081677a274820733086287cd9cca950ea822c2f37f5cd29b6d7d5"
    end
  end

  def install
    bin.install "ocloud"
    prefix.install "LICENSE.md" if File.exist?("LICENSE.md")
    prefix.install "THIRD-PARTY-NOTICES.txt" if File.exist?("THIRD-PARTY-NOTICES.txt")
  end

  test do
    assert_match "ocloud #{version}", shell_output("#{bin}/ocloud --version")
  end
end
