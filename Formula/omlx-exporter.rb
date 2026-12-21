class OmlxExporter < Formula
  desc "Prometheus exporter for oMLX, a local LLM server on Apple Silicon"
  homepage "https://github.com/hsienchiaolee/omlx-exporter"
  url "https://github.com/hsienchiaolee/omlx-exporter/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "4d8b9af006f5188b3ad96385b5b565dc4960048c6425f995a8270cd5866c126d"
  license "MIT"
  head "https://github.com/hsienchiaolee/omlx-exporter.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.build=#{version} -X main.version=#{version}"), "."
  end

  service do
    run opt_bin/"omlx-exporter"
    keep_alive true
    log_path "~/Library/Logs/omlx-exporter.log"
    error_log_path "~/Library/Logs/omlx-exporter.log"
  end

  test do
    # Deterministic startup refusal without a key source (never in argv).
    assert_match "no admin key", shell_output("#{bin}/omlx-exporter 2>&1", 1)
  end
end
