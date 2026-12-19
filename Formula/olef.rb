class Olef < Formula
  desc "Drive Android apps from the command-line with streaming JSON events"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/olef/releases/download/v3.19.1/olef-aarch64-apple-darwin.tar.gz"
      sha256 "40b13eaa62ab06346c80a0ab9a1b2601b479bd1a5822cf64efa80133e7071df7"
    else
      url "https://github.com/olef-dev/olef/releases/download/v3.19.1/olef-x86_64-apple-darwin.tar.gz"
      sha256 "628558175ad7d24f54e37ca49638d8247e2d313dba1b6817ba5908ac55331bef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/olef/releases/download/v3.19.1/olef-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "542cc5221c2d7d9408c9611002cbb608026038a5bfb7ded5f3bfe6cfd7e7e7db"
    else
      url "https://github.com/olef-dev/olef/releases/download/v3.19.1/olef-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5998c42b3a8afc2e4b800f84dbec5c392fd0df0a2b794cff84a82df7d0269d29"
    end
  end

  def install
    bin.install "olef"
    # The pre-rename command; v2 scripts keep working.
    bin.install_symlink "olef" => "shadowdroid"
    prefix.install "LICENSE.md" if File.exist?("LICENSE.md")
    prefix.install "THIRD-PARTY-NOTICES.txt" if File.exist?("THIRD-PARTY-NOTICES.txt")
  end

  test do
    assert_match "olef #{version}", shell_output("#{bin}/olef --version")
  end
end
