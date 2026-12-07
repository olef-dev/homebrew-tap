class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "5e9ec476c317ef665afcaa4ae50aa142dcc8bbc41391553650b7e3fec76c507f"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "ef06dec1c5c4b18309c47694d6de0de2bd569653aebd5ab04241f5c0c8c83eac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b82ccf9e8e3c9d0769fa2eb4e429d3265ce852834e19deef95aee6f86ca70758"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "451aa4e1529d3f5e36c93b9bd17e84084f3af0de6551d148a8c3bd59de82d8ec"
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
