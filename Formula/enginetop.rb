
class Enginetop < Formula
  desc "Monitor Everything. Optimize Intelligence."
  homepage "https://github.com/UdayabaskarG/enginetop"
  version "0.3.0"

  if Hardware::CPU.arm?
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.0/enginetop_0.3.0_darwin_arm64.tar.gz"
    sha256 "598b42833018a1923d243e170bd7627ee52a221fe26b9e76bed2a25a16553070"
  else
    url "https://github.com/UdayabaskarG/enginetop/releases/download/v0.3.0/enginetop_0.3.0_darwin_amd64.tar.gz"
    sha256 "5f78d57223107321ba668a74802d8722fd1be9d06d7e582e37f91297b46970d5"
  end

  def install
    bin.install "enginetop"
  end

  test do
    assert_match "enginetop 0.3.0", shell_output("#{bin}/enginetop version")
  end
end
