class Gomniroute < Formula
  desc "Local LLM gateway that speaks every major wire protocol"
  homepage "https://github.com/kiliczsh/gomniroute"
  url "https://github.com/kiliczsh/gomniroute/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "dd2ff41760d49e4c00302b2804e471cc3a851126ff2d3d22868b12a8275d29d6"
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
