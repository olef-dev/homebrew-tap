class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "d05318cb3f5eec106a23d3dbc01e4b6a921801d38939082022e9bbfc9ba246ad"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "ecccdce4f0c0b7a15b9db56a8fa53b640462035e9813ee3842fb97e79a897725"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca4f69a0e5419e16613035053b41d81388ea0628145296f1e9989ed1b57bde07"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.11.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16913edca2a96d997e376ddd4db74ffd4f42ba8d794655c9caee07e76a67c9d1"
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
