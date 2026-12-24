class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "8685aef9967aa15132784e864cf515447574942cb233b9bc3317d54b1c9cdf6d"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "f6f960cf64e4b9adc181e8f97cd4dc5b0efb37bb9f6bebbf68938cea930ed805"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d284930bfc2b7d1972c962965e61b23c445ffd51046efa12095daf12b9f070e"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37faa7eb7ee8db6e85ae5c0bb19e09c1c6f12b2281854c5740afe4e069d2cdcc"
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
