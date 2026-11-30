class Tfw < Formula
  desc "Tunnel local ports through Traefik"
  homepage "https://github.com/vasyakrg/traefik-forwarder"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.4.0/tfw_0.4.0_darwin_arm64.tar.gz"
      sha256 "c9772ed88a94bf9985362a7aea1adb3b057022e7ff91a297055885b256485a8a"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.4.0/tfw_0.4.0_darwin_amd64.tar.gz"
      sha256 "c7213634615260044dee7d96b2791c3d71d71b73e7884b67636b02da0d5fe6ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.4.0/tfw_0.4.0_linux_arm64.tar.gz"
      sha256 "8b9dfd48d534f2882826850437082165e2036dabde4f868ac82a687f167edd0f"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.4.0/tfw_0.4.0_linux_amd64.tar.gz"
      sha256 "06cd54aa56daad38ada414734ba569e11ebef2b76bc449b3acbd6488486edac7"
    end
  end

  def install
    bin.install Dir["tfw_*"].first => "tfw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfw --version")
  end
end
