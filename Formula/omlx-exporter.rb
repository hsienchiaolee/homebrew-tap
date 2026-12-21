class OmlxExporter < Formula
  desc "Prometheus exporter for oMLX, a local LLM server on Apple Silicon"
  homepage "https://github.com/hsienchiaolee/omlx-exporter"
  url "https://github.com/hsienchiaolee/omlx-exporter/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "9177a0d8bd6ea50de455cc391ea49e3eacfaa703d6202c1f0fbb4c24c46461b0"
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
