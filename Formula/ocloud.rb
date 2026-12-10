class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.8.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "fd9e22aafde8dbf86b0b58bb2878a9cf387a3e785d38ee054fbaa789606473f7"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.8.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "d32920e002ec3a739f3c6cddd758745fe06d765924e048a02b0c1ab54f94ec0a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.8.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfbcec295d8964c2c35ebf626be7e50f99baa253f8cf5d80a68bf39dd569a131"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.8.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b073dd03b5f7bd169b4ed5a0b903794d8550311e3bda366bb43d2b6f5ea32c6f"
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
