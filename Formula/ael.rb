class Ael < Formula
  desc "Verify repository specifications against source code"
  homepage "https://ael.sh/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-aarch64-apple-darwin.tar.gz"
      sha256 "28706e5ec4373fa09a58b8ffcd8683aee5a4ae2543779331ee842958372fa016"
    end
    on_intel do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-x86_64-apple-darwin.tar.gz"
      sha256 "0ecb43e3bdb0d7b90b42e49e941dd3ab46d9cfb72e8fce1822fe172a442202cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09456de5f2de2560cd496b8509034458077e1db5ab458e19edc652a643d38ecb"
    end
    on_intel do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77fb50379f891f3ae3923cd16dbd9d64b5da8dfcbc3b19fc58583ac9240c4b4c"
    end
  end

  def install
    bin.install "ael"
  end

  test do
    assert_equal "ael #{version}", shell_output("#{bin}/ael --version").strip
  end
end
