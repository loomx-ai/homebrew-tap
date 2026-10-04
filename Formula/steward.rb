class Steward < Formula
  desc "Discover, understand, and safely clean up cloud resources"
  homepage "https://loomx.ai/steward"
  version "0.4.0"
  license "Apache-2.0"
  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.4.0/steward_0.4.0_darwin_arm64.tar.gz"
      sha256 "84f2b1453976e638b1015ee5e6ae0a404c15a1e231c8b2046fd256f8e1489268"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.4.0/steward_0.4.0_darwin_amd64.tar.gz"
      sha256 "c85eebf4ab2317b737c04fd4fbbc7b7d6e5d0557b087d601325ee45e526c5405"
    end
  end
  on_linux do
    depends_on "ca-certificates"
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.4.0/steward_0.4.0_linux_arm64.tar.gz"
      sha256 "be5a7928afdf191cbc908cdfeb2fc4a8c04768a47a3eb0dae8bedd13d809e867"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.4.0/steward_0.4.0_linux_amd64.tar.gz"
      sha256 "fb07d5ae22d45c0fdb23f5e24311d26a227dafb764404771f2034c5b5da8fe1a"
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
