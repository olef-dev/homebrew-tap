class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.15.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "017d2ad03976b45742014bd5a1febfaa31ae0b1d91c40be721a2f0c20732bdaa"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.15.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "298f07c272bfb276d54af90568701dd00a3fa46474d8b6622f84d83dfd81a930"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.15.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89a7f8179ba579527b34cc6ced97f4dc2a50c5695ac00af6e4e7ac6e76136914"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.15.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1282259ccfb431f2a9e69d93bd34f82548d3cda81aa14b152f09cf63441099b1"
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
