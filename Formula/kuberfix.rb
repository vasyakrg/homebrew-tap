class Kuberfix < Formula
  desc "Local browser UI for troubleshooting Kubernetes"
  homepage "https://github.com/vasyakrg/kuberfix"

  on_macos do
    on_arm do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.1.0/kuberfix_0.1.0_darwin_arm64.tar.gz"
      sha256 "4921f9ae89f9220514b47ebc7145ab446c539b1e13735ebe740e1d5258e51ab5"
    end
    on_intel do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.1.0/kuberfix_0.1.0_darwin_amd64.tar.gz"
      sha256 "736b777f48b26c91efe24960d0c927112ced7233104fa7389f1a1c48ce160432"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.1.0/kuberfix_0.1.0_linux_arm64.tar.gz"
      sha256 "3df806000a48d2672cabe7a85abf752d7406d03f1a50fc5b52baa8dc268e9799"
    end
    on_intel do
      url "https://github.com/vasyakrg/kuberfix/releases/download/v0.1.0/kuberfix_0.1.0_linux_amd64.tar.gz"
      sha256 "a813b90bfe67b8ee9962e4aed84f77b21fb970842ca29a02f1c21378b67c7004"
    end
  end

  def install
    bin.install "kuberfix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kuberfix --version")
  end
end
