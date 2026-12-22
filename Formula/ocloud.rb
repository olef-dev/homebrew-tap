class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.14.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "b53a2dc4ecd3a09190466eb0445e5670879cf835ca5db52157f1efb375f1e433"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.14.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "a2a85e8456bbee9674b16612c99cedb86ad2f72b875813fb2d4567bd2935d0a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.14.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90fe61213f28a640197aa98a4d748498779d6388cbf531611b3b8479af914bde"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.14.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c54439971971afd74c3d563bf99f0d194be7fc10c6adc8920b485fa5f98afc14"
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
