class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.18.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "d72794e2d0e3e4b937899818e223c55060ebf19b6415c9f8581290563ce71e7b"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.18.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "43ce0316057ec47ff086a79443110f6169a5008da044b0e7a48f2ad317c356b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.18.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd7e2f688ff3761620ef413b6b0f17bc04f60aa1465d8b82e42d81cbda292269"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.18.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b09f56657b9be95fffbd2568642963dbb86a8a2313a9de79eb2f2925fcb0b6ee"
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
