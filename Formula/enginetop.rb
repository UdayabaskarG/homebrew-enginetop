
class Enginetop < Formula
  desc "Monitor Everything. Optimize Intelligence."
  homepage "https://github.com/UdayabaskarG/enginetop"
  version "0.3.1"

  if Hardware::CPU.arm?
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.1/enginetop_0.3.1_darwin_arm64.tar.gz"
    sha256 "79ba4673033e56847135371204ccebb5767d9670e8f4c4a47fb4ad2c297242e3"
  else
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.1/enginetop_0.3.1_darwin_amd64.tar.gz"
    sha256 "522f08380d454d437e7135f9f4ed4b7c8b637cd2f3afe76e017da5ab69880200"
  end

  def install
    bin.install "enginetop"
  end

  test do
    assert_match "enginetop 0.3.1", shell_output("#{bin}/enginetop version")
  end
end
