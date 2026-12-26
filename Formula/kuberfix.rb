class Kuberfix < Formula
  desc "Local browser UI for troubleshooting Kubernetes"
  homepage "https://github.com/vasyakrg/kuberfix"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.2.0/kuberfix_0.2.0_darwin_arm64.tar.gz"
      sha256 "1826dccb2e57d3109b6ca3a808acbab86fda0eeb7336258af548ad4a54712936"
    end
    on_intel do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.2.0/kuberfix_0.2.0_darwin_amd64.tar.gz"
      sha256 "e812284006324d927e8b308f2dbc64d9dd505e1750abde12eaa350b12975e284"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.2.0/kuberfix_0.2.0_linux_arm64.tar.gz"
      sha256 "b809fac5359c2d78a037236b98ee5f7358f2461f06ab0a2a812938678db08ce6"
    end
    on_intel do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.2.0/kuberfix_0.2.0_linux_amd64.tar.gz"
      sha256 "9c5bbdf6af72082225f7cf6c7cf7375d294abbdbb839e47892054fab2389e546"
    end
  end

  def install
    bin.install "kuberfix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kuberfix --version")
  end
end
