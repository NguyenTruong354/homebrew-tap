class LiveServe < Formula
  desc "Tiny live-reload dev server: one binary, no Node.js"
  homepage "https://github.com/NguyenTruong354/live-serve"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NguyenTruong354/live-serve/releases/download/v0.5.0/live-serve-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2c031738a9220fe7743afb7550d3743a49b8f4a5cb042ce1a2f4a4bf7a829743"
    end
    on_intel do
      url "https://github.com/NguyenTruong354/live-serve/releases/download/v0.5.0/live-serve-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "3daccd65ed101088778035d972104ab778596cbb1d49f50f853889f911b3d0aa"
    end
  end

  # Static (musl) binaries: they run on any distribution, old glibc included.
  on_linux do
    on_arm do
      url "https://github.com/NguyenTruong354/live-serve/releases/download/v0.5.0/live-serve-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00d651f8eec1efdb2b5a3441668deb9385c7ff3081f48a918bdec97621b1d837"
    end
    on_intel do
      url "https://github.com/NguyenTruong354/live-serve/releases/download/v0.5.0/live-serve-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4577ae3ae57256d485a4475b804444fce077b24c65822e53278dec18b26d6cf5"
    end
  end

  def install
    bin.install "live-serve"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/live-serve --version")
    (testpath/"index.html").write "<h1>hi</h1>"
    port = free_port
    pid = spawn bin/"live-serve", testpath, "--port", port.to_s, "--strict-port", "--no-reload"
    sleep 1
    assert_match "<h1>hi</h1>", shell_output("curl -s http://127.0.0.1:#{port}/")
  ensure
    Process.kill("TERM", pid) if pid
  end
end
