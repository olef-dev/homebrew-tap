class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "73c6a6fcbf5c213ca38abc53ff1b138e68bfa098cc773c910e40fb7e08fbf295"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "a76edf5c5a0718f97451ec8bfa34914a133f5e05c247dc0d446de70e8b7a6dd2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08b610b8b41ba0f492df55dce4c5da6537e5b7c3e22ddff667ac87c36dcdf197"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63f8c43118f4a2ec5b9277f98cb6641c28dd51da89b9c987848d18ab3874bf47"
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
