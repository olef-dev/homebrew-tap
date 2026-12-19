class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.13.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "9c5222f0da61ef9f801c9287fcbb08b80944210f371788704c92da79b8bb6bb4"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.13.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "789c4d60e214f6787379c2d9dd6414a1a8c93284276afc554cae3b56a63bd63b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.13.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8abc4a9f7175f2e67f6c313c0a4a256d45b0354a0431866681295f0dd5b153b"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.13.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "242bf372e3e13d3020ad888169ea95f5cb2879547cd5d5386ced0adbb4e931ea"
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
