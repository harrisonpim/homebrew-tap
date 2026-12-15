class DotenvStripout < Formula
  desc "Git filter that strips the values from committed .env files"
  homepage "https://github.com/harrisonpim/dotenv-stripout"
  version "0.10.0-rc.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0-rc.1/dotenv-stripout-aarch64-apple-darwin.tar.gz"
      sha256 "47e1b08c14296b9e71ebe92acf68da99c32e415553b3b0b8a07889693c57576e"
    end
    on_intel do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0-rc.1/dotenv-stripout-x86_64-apple-darwin.tar.gz"
      sha256 "075ba8c13631629e8c88e18243296a364ba66e350a9faf2fa56d5b981d413625"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0-rc.1/dotenv-stripout-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ecaa57ceaf1971dfcd56ef222c4e46a3640afe0e9cb0f260cadc97d16956f612"
    end
    on_intel do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0-rc.1/dotenv-stripout-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e3e9c3f653b06964950df88e59d34b99ce3f192d7be9485e746c0856481a027"
    end
  end

  def install
    bin.install "dotenv-stripout"
  end

  test do
    assert_equal "K=\n", pipe_output("#{bin}/dotenv-stripout", "K=v\n")
  end
end
