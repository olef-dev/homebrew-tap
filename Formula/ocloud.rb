class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "fc22d40dc5d6d9c6a6acdfc80935ebfb08a7ac5e55ed753d4e7117d912185292"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "d136b78aad4c246bdfc23967c33cac7d083b74dfc5945aa1fa0869b505e7f096"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f75188c3722084c1601181db429e9e84713104eafb624bd280a4ef259841966"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.17.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba2342bede0c33f6c8daf092d27cecc237df2b640ad54f93630655549c322929"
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
