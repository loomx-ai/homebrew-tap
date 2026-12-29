class Steward < Formula
  desc "Discover, understand, and safely clean up cloud resources"
  homepage "https://loomx.ai/steward"
  version "0.5.0"
  license "Apache-2.0"
  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.5.0/steward_0.5.0_darwin_arm64.tar.gz"
      sha256 "6137b8cb064776ec659fe2f6b2c555138511a146d17d7faa5d297e59e3cae1be"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.5.0/steward_0.5.0_darwin_amd64.tar.gz"
      sha256 "f9f26f05c5020eb9568864cab5a926a1909d8d8910dbbb36d466c0ed1ddbf690"
    end
  end
  on_linux do
    depends_on "ca-certificates"
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.5.0/steward_0.5.0_linux_arm64.tar.gz"
      sha256 "9efc55edd9fab264da623032122b7912dcefa1bb2c0a2647a97bd2961352fee1"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.5.0/steward_0.5.0_linux_amd64.tar.gz"
      sha256 "b6cacc9cfe241def165e835467756f8763d5eaa95a5c01a09118bdef54f6ebe2"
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
