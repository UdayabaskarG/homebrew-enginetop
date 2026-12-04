class Aitop < Formula
  desc "Monitor Everything. Optimize Intelligence."
  homepage "https://github.com/UdayabaskarG/aitop"
  version "0.3.0"

  if Hardware::CPU.arm?
    url "https://github.com/UdayabaskarG/aitop/releases/download/v0.3.0/aitop_0.3.0_darwin_arm64.tar.gz"
    sha256 "45f46794a371789abe9ac753edf2b985b1f5b688189b5d8107847cd0070faca2"
  else
    url "https://github.com/UdayabaskarG/aitop/releases/download/v0.3.0/aitop_0.3.0_darwin_amd64.tar.gz"
    sha256 "b1603c9f552f374b871b292381a4c00c8663096c5fe1b1552aad81280e59b1e0"
  end

  def install
    bin.install "aitop"
  end

  test do
    assert_match "aitop 0.3.0", shell_output("#{bin}/aitop version")
  end
end

