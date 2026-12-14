class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "425a56793f393b60ecb4b7163724b62f2e32ae9e37eddfe0e771abe88c81950d"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "f3dbdab10ca721b7c79336fed91501844ad24167a54375ccc739d40efed94907"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06baea08f554ac3bba0bfc53cdd87f5ed2aea008f8f943bb65c3c17614fcafcb"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9cff10d9f8cd0df007e2f6e69e60032fef6b01c2fa84b4f8cd3f75485cd5faa"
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
