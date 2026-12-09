class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.7.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "7838aa053baa45c74e4c05a6aba1daaf6f464d0d48098f1af4278cd8daa29750"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.7.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "7627e80b700603c5b9fefb063ec42ab8a0c1f3937c2fdeacc9d60086121b3366"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.7.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c97d00e7fd9d057bc19f8da32fecd9faf6441153a6612cca426e9bdee4287ed"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.7.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a02f3d5b5317b4d79000be065f5c25a8041ff03d68dc7becb02225889f51614"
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
