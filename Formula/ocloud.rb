class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "e70c1360f025e7939b565b79290ca4d8e9162821a5110b85c47c9730d0238caa"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "e7cda4f6f09fbea5bf8181a43f8e22a29d3140fa2d616fbe7b995c50cf84ee8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57c82b289468908e167745be92bf0ab5aaab9e6458159ce8ef530efb16150c6c"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.9.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0c77c4b7cbb75fb535de82fdf43c489e480f8a4d3392739582b13779301819a"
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
