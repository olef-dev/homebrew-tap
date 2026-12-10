class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "c6338bf0ff83ad9b08d76e39c231da940e7b6db88f7cdabca71c3072f659b26a"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "0adbc46f645880566f2f71c9b46777f3df63cc95f5935856c1b65f1024d64cb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab82bef08ff91d75feb1329336d9f3791eaf69fa756ae3969ebf7bc0b88e928c"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.10.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7aadcca0ce2cb166b47c8d016592878b124a2aee48d6d319e8be27d07a78e0d9"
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
