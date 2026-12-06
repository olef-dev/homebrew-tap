class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.1/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "0d9dda90bf282d9737da3257ba3a6a0c0c1bac7fdf290292ebbf686be8e29be7"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.1/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "fe46acf4925a73248188770b2ff5868146126745d079409d2422ea122c6896af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.1/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4957e760b50982d4a627687f7bdd856faacdf5fedd99ab04b591fd691a8b5db8"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.1/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "129ee2966060569d26c197d52408083326e2d2fd2cc6c557ca9e0707c562cedf"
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
