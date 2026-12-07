class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "3870cabe72600fda455b91b449ed284786ebc1aeae7c8b099c684202cf87c21d"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "9eb10dc4f590c68374ffdf0b7352aaa738ddb0fd953a63c6106cf37ae6b564c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cda33387877011b9710e00893f2d7ed328bf738af317cc45f442016ca540d573"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c135cff511e672c583eb6b6e28b9c534e64564f005856d9a55a5539ae9cc60e"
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
