
class Enginetop < Formula
  desc "Monitor Everything. Optimize Intelligence."
  homepage "https://github.com/UdayabaskarG/enginetop"
  version "0.3.2"

  if Hardware::CPU.arm?
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.2/enginetop_0.3.2_darwin_arm64.tar.gz"
    sha256 "3dccdb934ee2b0e5753476bab7020f3d62254772d58fbc26e0bd9ee87651ee6f"
  else
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.2/enginetop_0.3.2_darwin_amd64.tar.gz"
    sha256 "d662622d0a6f72e6f89ce5e99af74d09a4af405b3bc5b63e113fa3cdb008c385"
  end

  def install
    bin.install "enginetop"
  end

  test do
    assert_match "enginetop 0.3.2", shell_output("#{bin}/enginetop version")
  end
end
