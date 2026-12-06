class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.0.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "ec490fa842b58272f5baebcd36376cb689b6c3cb6a7f4148504c3ee62330b1cd"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.0.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "c63e783c3804b219100e8219158edcf8354b1835df82dde132c5125cabae5519"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.0.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3c010f55e07e735cb231e2742d1a3f032206dc46093c15b78913af4590077cd"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.0.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cad5fdc65081fdca3770452484d043f2dd8b93edd41e3f37932938c28e8acda8"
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
