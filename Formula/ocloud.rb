class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.6.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "8902f3ba375093e8eda648dbe37403254f796d194582b6b3a5563640179d4d71"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.6.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "24524e7d5153d69d08499d61024f5daf78d83352495ed033eb9a6562005d1e23"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.6.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d70df5e5c60feaf5435bbbe4b54ed7b1b9f73d54def402c8bfcc389b51c99c72"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.6.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f77a2ac6c20037770d4d1afc5883e0b1c286bb597dc5c774d3b7d4bc1d0b1a76"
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
