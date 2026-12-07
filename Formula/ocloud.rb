class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.2/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "2db26dc43088b66d510fec9c735aa7317f67c9ebf962d8196dc9635252fe5040"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.2/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "2ff82a623c1dfb43947439c33632b4ddb7869306d0833f9a66a07d27c11bd75a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.2/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c1b45470dda16ae039b37d63c591eee553e06090f9b70c4dd79ed5d1a43587b"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.3.2/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7984b7c46fe6f0bad63f09fc3b02ab309dd774f15536a62ceaf96c77f2cee515"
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
