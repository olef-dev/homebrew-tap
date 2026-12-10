class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "8a8e84bee894e42b9f72ad11d01d72e53ab922c0ccd98365d6f05fde4f778651"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "46f01114841ba0ee205f03a15b4c3ca19659dd55b036266257728fd3927c9484"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c7eaeee951ee2a7b81c40c848496903d8f47b77de0f5e71915e29ccf4848f8b"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d64e2ce3533548b4e9d69beec90d875b99d3718119d88713c4ab0dc86b391e9"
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
