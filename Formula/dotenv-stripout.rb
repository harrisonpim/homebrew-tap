class DotenvStripout < Formula
  desc "Git filter that strips the values from committed .env files"
  homepage "https://github.com/harrisonpim/dotenv-stripout"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0/dotenv-stripout-aarch64-apple-darwin.tar.gz"
      sha256 "ad514af5ae79c2078c18911b5e110f9b4d16d0db4f3d2614afc91bd2546da2fd"
    end
    on_intel do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0/dotenv-stripout-x86_64-apple-darwin.tar.gz"
      sha256 "2db3aa7c6ba03f5781bf031ad7e0f9fa5a9613604056f92241b94cdf2f5d4d0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0/dotenv-stripout-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb9aa79d3047e20cd03045c071a7b0ec3442e66652836a37308d6a490b661cd1"
    end
    on_intel do
      url "https://github.com/harrisonpim/dotenv-stripout/releases/download/0.10.0/dotenv-stripout-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c4177c9fa76b75b5663f6e7493a2a0a720b454ee3ab7566c16e67e0f18ec001"
    end
  end

  def install
    bin.install "dotenv-stripout"
  end

  test do
    assert_equal "K=\n", pipe_output("#{bin}/dotenv-stripout", "K=v\n")
  end
end
