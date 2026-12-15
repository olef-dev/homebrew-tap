class Ocloud < Formula
  desc "Olef Cloud CLI — scopes, flows, approvals, workspaces and Blueprints on Olef 4"
  homepage "https://olef.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.12.0/ocloud-aarch64-apple-darwin.tar.gz"
      sha256 "bcfdd975c552a852859b60c9bb2fb9dc060b2fe9078eaa5b2379d8b8930f6620"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.12.0/ocloud-x86_64-apple-darwin.tar.gz"
      sha256 "1ecd286f27e7da074c8215542cb92c5549b67edffde323235d75ffb54f48cf54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/olef-dev/ocloud/releases/download/v4.12.0/ocloud-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4dfa23ada1a89b0da6703807daab42ed801efb530406e6e2913adf7d702d5b4"
    else
      url "https://github.com/olef-dev/ocloud/releases/download/v4.12.0/ocloud-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "426c22f170c6283076c927a3caf874d2fbf27db048ae0edcd834ec53415a6036"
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
