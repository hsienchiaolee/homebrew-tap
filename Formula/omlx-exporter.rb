class OmlxExporter < Formula
  desc "Prometheus exporter for oMLX, a local LLM server on Apple Silicon"
  homepage "https://github.com/hsienchiaolee/omlx-exporter"
  url "https://github.com/hsienchiaolee/omlx-exporter/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "91c605c902967bec011e6ff363d60dcd5b355fb2a69de2bb1569f23db8240021"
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
