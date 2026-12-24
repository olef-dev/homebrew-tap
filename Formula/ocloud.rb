class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "7a4f10589649f244397579fd9936aa5096ea3bb2268f0b7d00fa45d0d840684a"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "46eba20594a3adcb2661dc64a181174fde44d843c3bf2d4032deacbe921d21ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c1711acb33280d7cc5b8f9aa72bfa60d2c5f93999739a60d22eab65ebb4bc0b"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.16.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e02b6ce5ed81c27b799142d8969f99bf9d26aebca2f4bf269f7c520776ef2afb"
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
