class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "f02e96075e3933c0749b0b5c6b9330077719e009816ec15de49654003da1d45c"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "1153f6f91f7da5750ae138894e78bee1de2431652f502d1b46a01626c40c7b7f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c95006c5e3c9715bae02455e8f8c400a89f8765d062ed8a88279f7109c054293"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.1.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b84596af9798e3944dcdc98dcdbc0aa3cfc54627e7defb053c1f3abdff0bb09"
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
