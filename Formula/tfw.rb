class Tfw < Formula
  desc "Tunnel local ports through Traefik"
  homepage "https://github.com/vasyakrg/traefik-forwarder"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.5.0/tfw_0.5.0_darwin_arm64.tar.gz"
      sha256 "7023215f0e06627b2d72fa7b854fbf47f3b9e6411c4543d4426fffbc6612f79c"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.5.0/tfw_0.5.0_darwin_amd64.tar.gz"
      sha256 "0fd2db8a56b9dda95f2ab3e072a5fa57644a13c56994dc1c4fe2998256a9724b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.5.0/tfw_0.5.0_linux_arm64.tar.gz"
      sha256 "f1f720dd875bfed5c0fd1215b200b54be2dcf725465bf5276ba2a218fe1cd6b6"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.5.0/tfw_0.5.0_linux_amd64.tar.gz"
      sha256 "f4958357c5d6f3c0a1722b0d9022931154237f5ca115977f6dc1d0dad399fa77"
    end
  end

  def install
    bin.install Dir["tfw_*"].first => "tfw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfw --version")
  end
end
