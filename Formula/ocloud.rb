class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.2.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "62e1f7093af4ad5301e17dee9700318f27e4f070d83b73fff9f8b9441a8b0b52"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.2.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "05c24160f737e7a2ebf91a9283d39c3b2c5f04405983d107bbd0d542366b5b1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.2.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37c2b5d45b115e8fa5a7696079ef2e55ac64a99d8c3bdaca0b5cb17e185c71d2"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.2.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2a61a01c3d13e9e7400ac0248e9bcb72aff3d841946bb490276eeb90c634010"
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
