class Tfw < Formula
  desc "Tunnel local ports through Traefik"
  homepage "https://github.com/vasyakrg/traefik-forwarder"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.8.0/tfw_0.8.0_darwin_arm64.tar.gz"
      sha256 "c8e9d4c7e28161cec4fd53a47583b59a4bbf9c51c6c46c86fb4e9c0152cb788c"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.8.0/tfw_0.8.0_darwin_amd64.tar.gz"
      sha256 "ed965de6a27b01a74a1eb93e2e7fd3d672f41d6a65eb470d9f1bd6af38f8dffa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.8.0/tfw_0.8.0_linux_arm64.tar.gz"
      sha256 "85998f48cbcd990c107a2741f7c59517e83f43680b3d9cd6435bdd4c240bf322"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.8.0/tfw_0.8.0_linux_amd64.tar.gz"
      sha256 "c337019a9973f1fbfb06afa016ee1c6aeff233d0b5937a26487f75e00e34ffca"
    end
  end

  def install
    bin.install Dir["tfw_*"].first => "tfw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfw --version")
  end
end
