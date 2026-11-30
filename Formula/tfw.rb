class Tfw < Formula
  desc "Tunnel local ports through Traefik"
  homepage "https://github.com/vasyakrg/traefik-forwarder"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.6.0/tfw_0.6.0_darwin_arm64.tar.gz"
      sha256 "d17ed0d242f3dd0766e9a7d20cd270244bea79824ed69c423c10e14d8a4761af"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.6.0/tfw_0.6.0_darwin_amd64.tar.gz"
      sha256 "639ec00e33429de14381f0f75b8bc7e5e7c40ff137281e1985a15fd8b6fd0769"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.6.0/tfw_0.6.0_linux_arm64.tar.gz"
      sha256 "e2db1109e2e1b5eb2fe08bf998eab296fe828e677113e22feab3531c9246fd99"
    end
    on_intel do
      url "https://github.com/vasyakrg/traefik-forwarder/releases/download/v0.6.0/tfw_0.6.0_linux_amd64.tar.gz"
      sha256 "c381945c78de9e321f1ae2ebef601a607731b4debdb022516552f19aae10b471"
    end
  end

  def install
    bin.install Dir["tfw_*"].first => "tfw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfw --version")
  end
end
