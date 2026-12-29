class Llmconfig < Formula
  desc "Manage local LLM, image, and speech models from one config file"
  homepage "https://github.com/kiliczsh/llmconfig"
  url "https://github.com/kiliczsh/llmconfig/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "f6f8fafc7e6101fd61881ce564bfc81e59b320b0a0cbcc8879e8e7424325139d"
  license "MIT"
  head "https://github.com/kiliczsh/llmconfig.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
    bin.install_symlink "llmconfig" => "llmc"
    generate_completions_from_executable(bin/"llmconfig", "completion")
  end

  test do
    ENV["LLMCONFIG_CONFIG_DIR"] = testpath
    assert_match version.to_s, shell_output("#{bin}/llmconfig version")
  end
end
