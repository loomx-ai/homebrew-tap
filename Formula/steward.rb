class Steward < Formula
  desc "Discover, understand, and safely clean up cloud resources"
  homepage "https://loomx.ai/steward"
  version "0.3.0"
  license "Apache-2.0"
  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.0/steward_0.3.0_darwin_arm64.tar.gz"
      sha256 "a962175a97563a9942b4b1f1a3135fc68559a758cf486bbf43c203587c3f928a"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.0/steward_0.3.0_darwin_amd64.tar.gz"
      sha256 "4d9857054fd08bd77f919e15c99612c6fec521eb7761254273f87dc7d1d676c1"
    end
  end
  on_linux do
    depends_on "ca-certificates"
    on_arm do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.0/steward_0.3.0_linux_arm64.tar.gz"
      sha256 "118593ab8e4f3f7cfbfe89e68ebb79fcc83b39879da3c00be2f4d1a090afddb6"
    end
    on_intel do
      url "https://github.com/loomx-ai/steward/releases/download/v0.3.0/steward_0.3.0_linux_amd64.tar.gz"
      sha256 "bdea5ec44d194d1acc768f1c0e324a84fd6bdcafb4606763c92bd8224cdbb5e1"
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
