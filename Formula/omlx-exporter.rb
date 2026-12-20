class OmlxExporter < Formula
  desc "Prometheus exporter for oMLX, a local LLM server on Apple Silicon"
  homepage "https://github.com/hsienchiaolee/omlx-exporter"
  url "https://github.com/hsienchiaolee/omlx-exporter/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "068caa579834a10c3886f783f92023862b52223aea53dc2483a0d8c5d0b1206a"
  license "MIT"
  head "https://github.com/hsienchiaolee/omlx-exporter.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.build=#{version}"), "."
  end

  service do
    run opt_bin/"omlx-exporter"
    keep_alive true
    log_path "~/Library/Logs/omlx-exporter.log"
    error_path "~/Library/Logs/omlx-exporter.log"
  end

  test do
    # Deterministic startup refusal without a key source (never in argv).
    assert_match "no admin key", shell_output("#{bin}/omlx-exporter 2>&1", 1)
  end
end
