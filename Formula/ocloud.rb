class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.3/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "b452c93356757a1b8b9407f104af75b2d6987c7165a9f9d4a88c834be254236a"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.3/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "914964dcb9d37a6606b52937407fda1524329f9e3422aed0c4e83709766db5a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.3/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b79e42e16c0c4fe137b28857990a30a4d35a9d7c5ef9725fc99188faad84bbfc"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.3/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee615fbf449f08c04342c192dd6b28176eca55fe3b6dd1664eafd324cde029a7"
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
