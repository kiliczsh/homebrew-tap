class Gomniroute < Formula
  desc "Local LLM gateway that speaks every major wire protocol"
  homepage "https://github.com/kiliczsh/gomniroute"
  url "https://github.com/kiliczsh/gomniroute/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "52f64793db1b732744f480b833e75057a5a8fe15a2fb660461e72a1b392937fc"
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
