class Tfw < Formula
  desc "Tunnel local ports through Traefik"
  homepage "https://github.com/vasyakrg/traefik-forwarder"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.7.0/tfw_0.7.0_darwin_arm64.tar.gz"
      sha256 "f441c9709a6a64d46603c59fb02900ca85c91190b7221b9c8778fa9d0aadc5aa"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.7.0/tfw_0.7.0_darwin_amd64.tar.gz"
      sha256 "427d202819f71b531a8640dceeb64ae82cdb5eb76ffb49b583646e4bde78b539"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.7.0/tfw_0.7.0_linux_arm64.tar.gz"
      sha256 "9e41bc033aeafba330b9694ecf7f1f3f26d0121070b8a20491e4dda056943961"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.7.0/tfw_0.7.0_linux_amd64.tar.gz"
      sha256 "3015ec34da31e6ff9509bd5dd825e918aa6decb78a488cfb2f9ba7c50ef24e13"
    end
  end

  def install
    bin.install Dir["tfw_*"].first => "tfw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfw --version")
  end
end
