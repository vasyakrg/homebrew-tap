class Tfw < Formula
  desc "Tunnel local ports through Traefik"
  homepage "https://github.com/vasyakrg/traefik-forwarder"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.3.0/tfw_0.3.0_darwin_arm64.tar.gz"
      sha256 "85dc03d5655b4757a5c2b096b38ee6a5ee99cbd36a600651f876cbf63499afc3"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.3.0/tfw_0.3.0_darwin_amd64.tar.gz"
      sha256 "0f7652281671265b85189f8028a77b4830b640855bba1e0ca98ff2425b2cddac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.3.0/tfw_0.3.0_linux_arm64.tar.gz"
      sha256 "39d880031aa098bfa4c4fe315928213ded303ad8a65a39644ba5d749fa79dda9"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.3.0/tfw_0.3.0_linux_amd64.tar.gz"
      sha256 "252f8b9845d015dea26b66c220184f7ea419ae705e42512ccaf7dc2ac0812b0e"
    end
  end

  def install
    bin.install Dir["tfw_*"].first => "tfw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfw --version")
  end
end
