
class Enginetop < Formula
  desc "Monitor Everything. Optimize Intelligence."
  homepage "https://github.com/UdayabaskarG/enginetop"
  version "0.3.0"

  if Hardware::CPU.arm?
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.0/enginetop_0.3.0_darwin_arm64.tar.gz"
    sha256 "REPLACE_WITH_ARM64_SHA256"
  else
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.0/enginetop_0.3.0_darwin_amd64.tar.gz"
    sha256 "REPLACE_WITH_AMD64_SHA256"
  end

  def install
    bin.install "enginetop"
  end

  test do
    assert_match "enginetop 0.3.0", shell_output("#{bin}/enginetop version")
  end
end
