class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.4.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "21c1cf54dab7de6a023c14320d9f88a943a732cdd92c3994433ccfcbebafd406"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.4.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "66adc57a3f3c27cf7729d2b2affcda60eb12310f4ded9f2dde073beaec4d8051"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.4.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "101b984a62e726c5c41a39b08f7ce5e9dbb3aec3b4341ff5957f8352f6089337"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.4.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4b0497df50ae13e814aef1da614cb5da1ba839c966f3a32b7e05d4f5060665c"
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
