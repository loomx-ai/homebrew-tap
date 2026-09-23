class Steward < Formula
  desc "Discover, understand, and safely clean up cloud resources"
  homepage "https://loomx.ai/steward"
  version "0.3.1"
  license "Apache-2.0"
  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.1/steward_0.3.1_darwin_arm64.tar.gz"
      sha256 "10b039fdf91a78c06bec4d35b0e8ea03004ad572e337aaf7a7b6a4db53dfc079"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.1/steward_0.3.1_darwin_amd64.tar.gz"
      sha256 "ff95859402c7f420de4bc1080c80a1fb31d210ca61954e4a534169e20d1c416c"
    end
  end
  on_linux do
    depends_on "ca-certificates"
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.1/steward_0.3.1_linux_arm64.tar.gz"
      sha256 "f8555e7e593af4bc3f7f541e3bb2ebb46eeeb5ca09258049f9103b1e3262208e"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.1/steward_0.3.1_linux_amd64.tar.gz"
      sha256 "58ff8166899ea06cab9f4e79f6d68de996e438fc76536620703e18ddfdf4a7a1"
    end
  end
  def install
    bin.install "steward"
    generate_completions_from_executable(bin/"steward", "completion")
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/steward --version")
  end
end
