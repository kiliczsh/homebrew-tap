class Gomniroute < Formula
  desc "Local LLM gateway that speaks every major wire protocol"
  homepage "https://github.com/kiliczsh/gomniroute"
  url "https://github.com/kiliczsh/gomniroute/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "ba59c19e87ac8c493216358fe5cc820a9a3735b0b44d9960aa188959015c6541"
  license "MIT"
  head "https://github.com/kiliczsh/gomniroute.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-X main.version=v#{version}"

    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/gomniroute"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gomniroute --version")
  end
end
